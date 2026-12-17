.class public Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;
.super Ljava/lang/Object;
.source "CommandDownloadFileResumeAble.java"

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
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final TMP_DOWNLOAD_POSTFIX:Ljava/lang/String; = "_tmpDownload"


# instance fields
.field private final destinationPath:Ljava/lang/String;

.field private final isLcpFile:Z

.field private isResume:Z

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
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;ZZ)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->isResume:Z

    .line 41
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->remoteUrl:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->destinationPath:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    .line 44
    iput-boolean p4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->isResume:Z

    .line 45
    iput-boolean p5, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->isLcpFile:Z

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Boolean;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->destinationPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_tmpDownload"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 63
    new-instance v1, Lde/telekom/epub/business/http/ConnectorDownload;

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/business/http/ConnectorDownload;-><init>(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 68
    :try_start_0
    iget-boolean v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->isResume:Z

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 69
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 70
    sget-object v3, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->LOG_TAG:Ljava/lang/String;

    const-string v4, "##### resume, does not delete the tmp file"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 75
    :cond_1
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v1, v0, v3, v2}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadFileResumeAble(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    move v2, v1

    goto :goto_3

    :catch_0
    move-exception v1

    goto :goto_2

    .line 77
    :catch_1
    :try_start_1
    new-instance v3, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v3}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 78
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 79
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->destinationPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->remoteUrl:Ljava/lang/String;

    iget-boolean v5, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->isLcpFile:Z

    invoke-virtual {v1, v3, v4, v2, v5}, Lde/telekom/epub/business/http/ConnectorDownload;->download(Ljava/io/File;Ljava/lang/String;ZZ)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 82
    :goto_2
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    if-eqz v3, :cond_2

    .line 83
    invoke-virtual {v3, v1}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallFailed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    if-eqz v2, :cond_4

    .line 88
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->destinationPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 90
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 92
    :cond_3
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    .line 94
    :cond_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 22
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandDownloadFileResumeAble;->executeCommand()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
