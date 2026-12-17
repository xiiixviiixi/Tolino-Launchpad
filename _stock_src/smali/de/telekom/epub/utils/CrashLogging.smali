.class public Lde/telekom/epub/utils/CrashLogging;
.super Ljava/lang/Object;
.source "CrashLogging.java"


# static fields
.field public static final CACHE_LAST_CRASH:Ljava/io/File;

.field public static final CACHE_SECOND_LAST_CRASH:Ljava/io/File;

.field public static final LAST_CRASH:Ljava/io/File;

.field public static final LAST_CRASH_FROM_CACHE:Ljava/io/File;

.field public static final SECOND_LAST_CRASH:Ljava/io/File;

.field public static final SECOND_LAST_CRASH_FROM_CACHE:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 18
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "lastCrash.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH:Ljava/io/File;

    .line 20
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v3, "secondLastCrash.txt"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->SECOND_LAST_CRASH:Ljava/io/File;

    .line 23
    new-instance v0, Ljava/io/File;

    const-string v1, "/cache/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    .line 25
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_SECOND_LAST_CRASH:Ljava/io/File;

    .line 28
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "lastCrash(mounted).txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH_FROM_CACHE:Ljava/io/File;

    .line 29
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "secondLastCrash(mounted).txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/utils/CrashLogging;->SECOND_LAST_CRASH_FROM_CACHE:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 108
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x400

    new-array p1, p1, [B

    .line 112
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 113
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 116
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method public static dumpStackToFile(Ljava/lang/String;Ljava/lang/Throwable;Ljava/io/File;Ljava/io/File;)V
    .locals 3

    const/4 v0, 0x0

    .line 44
    :try_start_0
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 45
    invoke-virtual {p2}, Ljava/io/File;->createNewFile()Z

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {p2, p3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 49
    :goto_0
    new-instance p3, Ljava/io/PrintWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {p3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    .line 50
    invoke-static {}, Lde/telekom/epub/utils/UtilsDeviceInfo;->getDeviceInfoString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "######################################### Stacktrace ####################################################"

    .line 51
    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    const/16 p2, 0x78

    .line 53
    invoke-static {p2}, Lde/telekom/epub/utils/UtilsDeviceInfo;->getLastLogs(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p3}, Ljava/io/PrintWriter;->close()V

    const-string p2, "lastCrash.txt ---> A crash was successfully dumped *YEEHAA*"

    new-array p3, v0, [Ljava/lang/Object;

    .line 55
    invoke-static {p2, p3}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 57
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lastCrash.txt \n ---> Can\'t dump the last crash to ../sd-card/.tolino folder: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " \n ---> Crash is dumped to ../cache  instead"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array p3, v0, [Ljava/lang/Object;

    invoke-static {p2, p3}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 58
    sget-object p2, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    sget-object p3, Lde/telekom/epub/utils/CrashLogging;->CACHE_SECOND_LAST_CRASH:Ljava/io/File;

    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/utils/CrashLogging;->dumpStackToFile(Ljava/lang/String;Ljava/lang/Throwable;Ljava/io/File;Ljava/io/File;)V

    :goto_1
    return-void
.end method

.method public static moveStoredCrashesFromCacheToSdCard()V
    .locals 3

    .line 72
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_SECOND_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    :try_start_0
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH_FROM_CACHE:Ljava/io/File;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/CrashLogging;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 75
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_SECOND_LAST_CRASH:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/utils/CrashLogging;->SECOND_LAST_CRASH_FROM_CACHE:Ljava/io/File;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/CrashLogging;->copyFile(Ljava/io/File;Ljava/io/File;)V

    const-string v0, "lastCrash.txt ---> Moved 2 new crash files to sd card"

    new-array v2, v1, [Ljava/lang/Object;

    .line 76
    invoke-static {v0, v2}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 77
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 78
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_SECOND_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const-string v0, "lastCrash.txt ---> Deleted 2 crash files from cache"

    new-array v2, v1, [Ljava/lang/Object;

    .line 79
    invoke-static {v0, v2}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "lastCrash.txt ---> Moving 2 crash files failed!!!"

    .line 81
    invoke-static {v1, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 83
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    :try_start_1
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH_FROM_CACHE:Ljava/io/File;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/CrashLogging;->copyFile(Ljava/io/File;Ljava/io/File;)V

    const-string v0, "lastCrash.txt ---> Moved 1 new crash file to sd card"

    new-array v2, v1, [Ljava/lang/Object;

    .line 86
    invoke-static {v0, v2}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    sget-object v0, Lde/telekom/epub/utils/CrashLogging;->CACHE_LAST_CRASH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const-string v0, "lastCrash.txt ---> Deleted 1 crash file from cache"

    new-array v2, v1, [Ljava/lang/Object;

    .line 88
    invoke-static {v0, v2}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "lastCrash.txt ---> Moving 1 crash file failed!!!"

    .line 90
    invoke-static {v1, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "lastCrash.txt ---> No new crash files at ../cache to move"

    .line 94
    invoke-static {v1, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static setLastOpenedBookInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "[Skoobe] "

    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [Author] "

    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [File path] "

    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastOpenedBookInfo(Ljava/lang/String;)V

    return-void
.end method
