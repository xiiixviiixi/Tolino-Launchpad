.class public Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;
.super Ljava/lang/Object;
.source "CommandDownloadSystemUpdate.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# static fields
.field public static final DESTINATIONPATH:Ljava/lang/String; = "/cache/update.zip"

.field public static TMPPATH:Ljava/lang/String;


# instance fields
.field private final context:Landroid/content/Context;

.field private final progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final remoteUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->remoteUrl:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    .line 54
    iput-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->context:Landroid/content/Context;

    .line 55
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->TMPPATH:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, "/data/share"

    .line 58
    sput-object p1, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->TMPPATH:Ljava/lang/String;

    .line 60
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->TMPPATH:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/update.zip_tmp"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->TMPPATH:Ljava/lang/String;

    return-void
.end method

.method private move(Ljava/io/File;Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    .line 160
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 161
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p2, 0x400

    new-array p2, p2, [B

    .line 167
    :goto_0
    invoke-virtual {v1, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 168
    invoke-virtual {v2, p2, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 172
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 175
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    const-string p1, "##### successfully moved"

    new-array p2, v0, [Ljava/lang/Object;

    .line 177
    invoke-static {p1, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 180
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static setRecovery()V
    .locals 5

    .line 192
    new-instance v0, Ljava/io/File;

    const-string v1, "/cache/recovery"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 194
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    goto :goto_0

    .line 195
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    .line 196
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 197
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 199
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "command"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 200
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 202
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_2
    const/4 v2, 0x0

    .line 205
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "--update_package="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "/cache/"

    goto :goto_1

    :cond_3
    const-string v4, "CACHE:"

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "update.zip"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->writeToFile(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "setRecovery is successful!"

    new-array v3, v2, [Ljava/lang/Object;

    .line 207
    invoke-static {v1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "Create recovery file : %s false!"

    .line 209
    invoke-static {v1, v0, v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    return-void
.end method

.method private static writeToFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 216
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 217
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "writeToFile failed"

    .line 220
    invoke-static {p0, v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Boolean;
    .locals 9

    .line 78
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetResellerTimestamp()V

    .line 79
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>()V

    .line 81
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 83
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 86
    :goto_0
    new-instance v0, Lde/telekom/epub/business/http/ConnectorDownload;

    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/http/ConnectorDownload;-><init>(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;)V

    .line 87
    new-instance v1, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->TMPPATH:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 88
    new-instance v2, Ljava/io/File;

    const-string v3, "/cache/update.zip"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsUpdateResume()Z

    move-result v3

    .line 92
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    if-eqz v3, :cond_0

    new-array v3, v5, [Ljava/lang/Object;

    const-string v4, "##### resume, does not delete the tmp file"

    .line 93
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 95
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 99
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 100
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 104
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->keepOnStart()V

    const/4 v3, 0x2

    const/4 v4, 0x1

    :try_start_1
    const-string v6, "########### tmpfile %s remoteUrl %s"

    new-array v7, v3, [Ljava/lang/Object;

    .line 107
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v5

    iget-object v8, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->remoteUrl:Ljava/lang/String;

    aput-object v8, v7, v4

    invoke-static {v6, v7}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    iget-object v6, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v6, v4}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadFileResumeAble(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_2

    .line 110
    :catch_2
    :try_start_2
    new-instance v6, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v6}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 111
    invoke-virtual {v6}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 112
    iget-object v6, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v6, v4}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadFileResumeAble(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result v0
    :try_end_2
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :goto_2
    new-array v1, v5, [Ljava/lang/Object;

    const-string v2, "##### downloading update.zip is broken by BackendException. Set Resumable!!"

    .line 117
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->keepOnStop()V

    .line 119
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    new-instance v2, Lde/telekom/epub/business/exceptions/BackendUpdateDownloadException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Downloading is broken by exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lde/telekom/epub/business/exceptions/BackendUpdateDownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 119
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallFailed(Ljava/lang/Throwable;)V

    .line 121
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :catch_3
    move-exception v0

    .line 115
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_3
    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "downloading update.zip is not broken by exception"

    .line 123
    invoke-static {v7, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->keepOnStop()V

    if-eqz v0, :cond_4

    new-array v0, v5, [Ljava/lang/Object;

    const-string v6, "##### successful"

    .line 126
    invoke-static {v6, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->keepOnStop()V

    .line 130
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v6

    invoke-virtual {v6}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateMd5()Ljava/lang/String;

    move-result-object v6

    new-array v3, v3, [Ljava/lang/Object;

    .line 132
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 133
    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v5

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v4

    const-string v4, "md5 from server: %s \nmd5 from file: %s"

    .line 132
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 135
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->setRecovery()V

    .line 136
    invoke-direct {p0, v1, v2}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->move(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    new-array v1, v5, [Ljava/lang/Object;

    const-string v2, "##### move the tmp file to update file"

    .line 137
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    move v5, v0

    goto :goto_4

    .line 140
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    new-instance v1, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;

    const-string v2, "file md5 don\'t match with the md5 from server."

    invoke-direct {v1, v2}, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallFailed(Ljava/lang/Throwable;)V

    :goto_4
    if-eqz v5, :cond_3

    .line 145
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->removeUpdateInformation()V

    .line 147
    :cond_3
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_4
    new-array v0, v5, [Ljava/lang/Object;

    const-string v1, "##### download was aborted by user"

    .line 149
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 150
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->keepOnStop()V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {v0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallCanceled()V

    .line 152
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->executeCommand()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
