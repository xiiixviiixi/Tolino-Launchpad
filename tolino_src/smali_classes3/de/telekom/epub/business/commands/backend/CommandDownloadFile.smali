.class public Lde/telekom/epub/business/commands/backend/CommandDownloadFile;
.super Ljava/lang/Object;
.source "CommandDownloadFile.java"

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


# instance fields
.field private cookieHeaderValue:Ljava/lang/String;

.field private final destinationPath:Ljava/lang/String;

.field private final isLcpFile:Z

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
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->cookieHeaderValue:Ljava/lang/String;

    .line 36
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->remoteUrl:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->destinationPath:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    .line 39
    iput-object p4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->cookieHeaderValue:Ljava/lang/String;

    .line 40
    iput-boolean p5, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->isLcpFile:Z

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Boolean;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 57
    new-instance v0, Lde/telekom/epub/business/http/ConnectorDownload;

    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/http/ConnectorDownload;-><init>(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->cookieHeaderValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->setCookieHeaderValue(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 62
    :try_start_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->destinationPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->remoteUrl:Ljava/lang/String;

    iget-boolean v4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->isLcpFile:Z

    invoke-virtual {v0, v2, v3, v1, v4}, Lde/telekom/epub/business/http/ConnectorDownload;->download(Ljava/io/File;Ljava/lang/String;ZZ)Z

    move-result v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v1, v0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    .line 64
    :catch_1
    :try_start_1
    new-instance v2, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 65
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 66
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->destinationPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->remoteUrl:Ljava/lang/String;

    iget-boolean v4, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->isLcpFile:Z

    invoke-virtual {v0, v2, v3, v1, v4}, Lde/telekom/epub/business/http/ConnectorDownload;->download(Ljava/io/File;Ljava/lang/String;ZZ)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 69
    :goto_1
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    if-eqz v2, :cond_0

    .line 70
    invoke-virtual {v2, v0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onCallFailed(Ljava/lang/Throwable;)V

    .line 73
    :cond_0
    :goto_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 19
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandDownloadFile;->executeCommand()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
