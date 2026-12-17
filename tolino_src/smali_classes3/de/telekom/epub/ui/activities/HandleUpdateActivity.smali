.class public Lde/telekom/epub/ui/activities/HandleUpdateActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "HandleUpdateActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;,
        Lde/telekom/epub/ui/activities/HandleUpdateActivity$HandleUpdateAsyncTask;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PATH_TO_ENGLISH_HELP_DOCUMENT:Ljava/lang/String; = "/sdcard/.tolino/documents/help_en.epub"

.field private static final PATH_TO_GERMAN_HELP_DOCUMENT:Ljava/lang/String; = "/sdcard/.tolino/documents/help_de.epub"


# instance fields
.field private isMigrationProcessStarted:Z

.field mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 682
    const-class v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 687
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isMigrationProcessStarted:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->deleteBackendSleepScreenImageFromSdcard()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->moveContentFromUserContentToBooksFolder()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->updateOldPreinstalledContent()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Z)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->startAutoImportFromLocalFilesAndCloseActivity(Z)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 73
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->deleteOldUserManual()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->updateSystemLocale()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->checkAndRename14xDemoContent()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->checkAndRenameBeDemoContent()Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->convertTextFrameSizePx2Dp()Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isMigrationProcessStarted:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Z)Z
    .locals 0

    .line 73
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isMigrationProcessStarted:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->cleanupOldUpdateInformation()V

    return-void
.end method

.method private checkAndRename14xDemoContent()Z
    .locals 3

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Wolfsblut - Jack London.epub"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 732
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/wolfsblut_de.epub"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fb04cb16f2f2760866b4fad9df9d83f1"

    .line 733
    invoke-direct {p0, v0, v2, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->renameFileAndUpdateDeliverable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private checkAndRenameBeDemoContent()Z
    .locals 3

    .line 741
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/demo1.epub"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 743
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/Patrick de Bruyn - Dodelijk verlangen.epub"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "F9B09D2DC48A0B833CD38C91E3D1B597"

    .line 745
    invoke-direct {p0, v0, v2, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->renameFileAndUpdateDeliverable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private cleanupOldUpdateInformation()V
    .locals 1

    .line 753
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateType()V

    .line 754
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateUrl()V

    .line 755
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateVersionName()V

    return-void
.end method

.method private convertTextFrameSizePx2Dp()Z
    .locals 8

    .line 944
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 945
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 949
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const/16 v2, 0x13

    .line 950
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "textFrameSize"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/16 v4, 0x14

    .line 957
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v2, v5

    const/16 v4, 0x3d

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v2, v6

    const-string v4, "deliverables"

    const-string v7, "textFrameSize>=? AND textFrameSize<=?"

    .line 959
    invoke-virtual {v0, v4, v1, v7, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 961
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const/16 v2, 0x3e

    .line 962
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    new-array v2, v6, [Ljava/lang/String;

    const/16 v3, 0x3f

    .line 966
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    const-string v3, "textFrameSize>=?"

    .line 968
    invoke-virtual {v0, v4, v1, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return v6
.end method

.method private deleteBackendSleepScreenImageFromSdcard()V
    .locals 4

    .line 764
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v0

    const-string v1, "suspend.jpg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 765
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "filePath: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 766
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 769
    invoke-static {v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "C8A85C155C33821F0861E3B9BBF776E0"

    .line 770
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "52C3F3B02026D059B28628BA9D16FC3B"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 771
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 772
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Found original backend sleepscren on sdcard. Cleanup successful."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private deleteContentByFilePath(Ljava/lang/String;)V
    .locals 3

    .line 787
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete content with content path: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 788
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 791
    :try_start_0
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 792
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 797
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BackendException during delete content: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 794
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BackendAuthorizedException during delete content: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 795
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private deleteOldUserManual()V
    .locals 6

    const-string v0, "/sdcard/.tolino/documents/help_de.epub"

    .line 805
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    const-string v1, "/sdcard/.tolino/documents/help_en.epub"

    .line 806
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 810
    :try_start_0
    new-instance v3, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v3, v0, v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    invoke-virtual {v3}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 812
    sget-object v3, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BackendException during delete old german help document: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 817
    :try_start_1
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 819
    sget-object v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BackendException during delete old english help document: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method private isPreinstalledContent(Ljava/lang/String;)Z
    .locals 6

    .line 841
    sget-object v0, Lde/telekom/epub/application/Constants;->PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 842
    invoke-virtual {p1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 846
    :cond_1
    sget-object v0, Lde/telekom/epub/application/Constants;->PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE_ADDITIONAL_FOR_REAGL:[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    .line 847
    invoke-virtual {p1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const-string v0, "demo1.epub"

    .line 851
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v4

    :cond_4
    return v2
.end method

.method private moveContentFromUserContentToBooksFolder()Z
    .locals 4

    .line 860
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Move content from the Eigene Inhalte folder to the books folder. First the files from database."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 864
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Eigene Inhalte"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 866
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Eigen inhoud"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 867
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 868
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->moveContentFromUserContentToBooksFolder(Ljava/io/File;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 870
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 871
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->moveContentFromUserContentToBooksFolder(Ljava/io/File;)Z

    move-result v0

    :cond_1
    return v0
.end method

.method private moveContentFromUserContentToBooksFolder(Ljava/io/File;)Z
    .locals 13

    .line 878
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object v0

    .line 879
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 880
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "_"

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 881
    sget-object v6, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    if-eqz v3, :cond_0

    .line 882
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 883
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v7

    .line 884
    invoke-virtual {v7, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 885
    invoke-direct {p0, v7}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isPreinstalledContent(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 886
    sget-object v6, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 888
    :cond_1
    sget-object v8, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "deliverable content Path: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " starts with: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ". So move the file to: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " and save the new contentPath to db."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 893
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 894
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v10, 0x1

    .line 896
    :goto_0
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 897
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v10, 0x1

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 898
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v12, v10

    move v10, v9

    move-object v9, v12

    goto :goto_0

    .line 900
    :cond_2
    invoke-virtual {v8, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_3

    return v5

    .line 904
    :cond_3
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4, v7}, Lde/telekom/epub/business/DataFacade;->updateDeliverableContentPath(JLjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 905
    invoke-virtual {v9, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return v5

    .line 911
    :cond_4
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 913
    sget-object v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Now check if any other files exist in the Eigene Inhalte folder. which are not imported. so move these files to the books folder and import these to the library"

    invoke-static {v1, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 916
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 918
    array-length v3, v1

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_7

    aget-object v7, v1, v6

    .line 919
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 920
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x1

    .line 922
    :goto_2
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 923
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v8, 0x1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 924
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move v8, v10

    goto :goto_2

    .line 926
    :cond_5
    invoke-virtual {v7, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_6

    return v5

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 931
    :cond_7
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    return p1
.end method

.method private removeOldManuals()V
    .locals 6

    .line 1032
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1034
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1035
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "manual"

    .line 1036
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1037
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1039
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->deleteContentByFilePath(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private renameFileAndUpdateDeliverable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 1058
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "try to rename file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1060
    invoke-static {p1}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1061
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1062
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 1064
    new-instance p1, Ljava/io/File;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1065
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1066
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4, p3}, Lde/telekom/epub/business/DataFacade;->updateDeliverableContentPath(JLjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1067
    sget-object p2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string p3, "file renaming: updating DB and Filesystem"

    invoke-static {p2, p3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return v0

    :cond_0
    return v1

    .line 1072
    :cond_1
    sget-object p2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "file renaming: file not in DB, renaming only filesystem"

    invoke-static {p2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1074
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1075
    invoke-virtual {p2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return v0

    .line 1079
    :cond_2
    sget-object p1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file renaming failed: wrong MD5 "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "should be: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1083
    :cond_3
    sget-object p2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "file renaming failed: file not found: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private startAutoImportFromLocalFilesAndCloseActivity(Z)V
    .locals 2

    .line 1091
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 1092
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_0

    const-string p1, "ACTION_IMPORT_OFFER_DELETION_OPTION"

    .line 1094
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1096
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startUpdateProcess()V
    .locals 2

    .line 1101
    new-instance v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;-><init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Lde/telekom/epub/ui/activities/HandleUpdateActivity$1;)V

    .line 1102
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1103
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/EpubApplicationInitializer;->addListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    goto :goto_0

    .line 1105
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;->onInitialized()V

    :goto_0
    return-void
.end method

.method private updateOldPreinstalledContent()V
    .locals 4

    .line 1115
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1119
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->removeOldManuals()V

    .line 1121
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 1122
    sget-object v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateOldPreinstalledContent... trying to updating for Locale: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1123
    new-instance v1, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, v2}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;-><init>(Ljava/util/Locale;ZZ)V

    invoke-virtual {v1}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->executeCommand()Ljava/lang/Boolean;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1125
    sget-object v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "updateOldPreinstalledContent... something went wrong by updating locale"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 1127
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private updateSystemLocale()V
    .locals 3

    .line 703
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "belgium_mark"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 705
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "nl"

    const-string v2, "be"

    .line 706
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    .line 707
    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    .line 708
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 710
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "pre14_mark"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 712
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 713
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    const-string v0, "persist.sys.language"

    const-string v1, "unknown"

    .line 715
    invoke-static {v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_2

    const-string v2, "en"

    .line 716
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 717
    invoke-static {v2, v1}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 718
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    goto :goto_0

    :cond_2
    const-string v0, "de"

    .line 720
    invoke-static {v0, v1}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 721
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    .line 724
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0b00c2

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 978
    sget-object v0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConfiguationChanged catched, no restarting!"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 979
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 985
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00c2

    .line 987
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->setContentView(I)V

    .line 988
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->mPreferenceManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    .line 990
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->startUpdateProcess()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 999
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 1000
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isMigrationProcessStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1001
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->isMigrationProcessStarted:Z

    .line 1002
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    .line 1003
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->startHomeScreen()V

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
