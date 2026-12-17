.class public Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;
.super Ljava/lang/Object;
.source "CommandReLoginWithRefreshToken.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static lastCall:J

.field private static final lock:Ljava/lang/Object;


# instance fields
.field private isDeleteToken:Z

.field private setBookshelfId:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    .line 30
    sput-wide v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->lastCall:J

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setBookshelfId:Z

    .line 33
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setBookshelfId:Z

    .line 33
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    .line 39
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    return-void
.end method

.method private executeReLogin()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 64
    sget-object v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-wide v1, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->lastCall:J

    const-wide/16 v3, 0x2710

    add-long/2addr v1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_6

    const-string v1, "oauth -> re-login with refresh token!"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    .line 66
    invoke-static {v1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0x191

    const/16 v4, 0x190

    .line 69
    :try_start_1
    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 72
    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v5

    .line 73
    invoke-static {v5}, Lde/telekom/epub/business/http/ConnectorOAuth;->sendRequestForAccessTokenWithRefreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 75
    invoke-static {v5}, Lde/telekom/epub/business/parser/JsonParser;->parseAccessTokenResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 76
    invoke-static {v5}, Lde/telekom/epub/business/parser/JsonParser;->parseRefreshTokenResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 78
    invoke-virtual {v1, v6}, Lde/telekom/epub/business/TokenManager;->setAccessToken(Ljava/lang/String;)V

    .line 79
    invoke-virtual {v1, v5}, Lde/telekom/epub/business/TokenManager;->setRefreshToken(Ljava/lang/String;)V

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sput-wide v5, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->lastCall:J

    .line 82
    iget-boolean v5, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setBookshelfId:Z

    if-eqz v5, :cond_6

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 83
    invoke-static {v2}, Lde/telekom/epub/utils/Utils;->getBookshelfId(Z)Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/TokenManager;->setBookshelfId(Ljava/lang/String;)V

    goto :goto_1

    .line 70
    :cond_0
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    const-string v2, "refresh is not set."

    invoke-direct {v1, v2}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lde/telekom/epub/business/exceptions/BackendWrongUserException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lde/telekom/epub/business/exceptions/BackendResponseException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    move-exception v1

    .line 99
    :try_start_2
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getHttpReturnCode()I

    move-result v2

    if-eq v2, v4, :cond_1

    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getHttpReturnCode()I

    move-result v2

    if-ne v2, v3, :cond_2

    :cond_1
    iget-boolean v2, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    if-eqz v2, :cond_2

    .line 101
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V

    .line 103
    :cond_2
    throw v1

    :catch_1
    move-exception v1

    .line 93
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v2

    if-eq v2, v4, :cond_3

    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v2

    if-ne v2, v3, :cond_4

    :cond_3
    iget-boolean v2, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    if-eqz v2, :cond_4

    .line 95
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V

    .line 97
    :cond_4
    throw v1

    :catch_2
    move-exception v1

    goto :goto_0

    :catch_3
    move-exception v1

    goto :goto_0

    :catch_4
    move-exception v1

    .line 87
    :goto_0
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 88
    iget-boolean v2, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->isDeleteToken:Z

    if-eqz v2, :cond_5

    .line 89
    new-instance v2, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandLogout;->execute()V

    .line 91
    :cond_5
    throw v1

    .line 106
    :cond_6
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method static synthetic lambda$execute$0(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 57
    throw p0
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "oauth -> re-login with refresh token!"

    .line 55
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 56
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/commands/login/-$$Lambda$CommandReLoginWithRefreshToken$E9WAF3ZWUOXF8p-E_ErxRPY2CkE;->INSTANCE:Lde/telekom/epub/business/commands/login/-$$Lambda$CommandReLoginWithRefreshToken$E9WAF3ZWUOXF8p-E_ErxRPY2CkE;

    .line 57
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 58
    invoke-virtual {v1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "oauth -> login result, from command: %b"

    .line 59
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 114
    const-class v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setDontSetBookshelfId()V
    .locals 1

    const/4 v0, 0x0

    .line 118
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setBookshelfId:Z

    return-void
.end method
