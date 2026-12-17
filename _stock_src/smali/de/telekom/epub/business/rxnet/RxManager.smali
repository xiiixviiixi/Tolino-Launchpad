.class public Lde/telekom/epub/business/rxnet/RxManager;
.super Ljava/lang/Object;
.source "RxManager.java"


# static fields
.field private static final OAUTH_TIMEOUT_MILLIS:J = 0x2710L

.field private static final SUBSCRIBER_TIMEOUT_MILLIS:J = 0x1f40L

.field private static isLoginOngoing:Z = false

.field private static lastCall:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static authFlow(ZZLde/telekom/epub/business/TokenManager;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lde/telekom/epub/business/TokenManager;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 90
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ikOCq9rtNY-5B6NljPx8guLjmcI;

    invoke-direct {v1, p2}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ikOCq9rtNY-5B6NljPx8guLjmcI;-><init>(Lde/telekom/epub/business/TokenManager;)V

    .line 91
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/rxnet/-$$Lambda$NTviMt8RWUCQ8-MAPViOBryk0mg;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$NTviMt8RWUCQ8-MAPViOBryk0mg;

    .line 116
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;

    invoke-direct {v1, p2, p0}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$05VMTm1r8aSm21G_lfN1IhiRfNY;-><init>(Lde/telekom/epub/business/TokenManager;Z)V

    .line 117
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance p2, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$fKT1QWCLd4Qv3c0zlgMj_9uhsOw;

    invoke-direct {p2, p1}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$fKT1QWCLd4Qv3c0zlgMj_9uhsOw;-><init>(Z)V

    .line 132
    invoke-virtual {p0, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$gUcAlltOjNRWvIWY8q1xeJAzuZc;

    .line 165
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static handleOngoingLogin()Lio/reactivex/rxjava3/core/Observable;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 55
    sget-boolean v0, Lde/telekom/epub/business/rxnet/RxManager;->isLoginOngoing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "oauth -> login is ongoing, subscribe to authFlow"

    .line 56
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$l2zd2l6OdNMdxerrw8UOKSgfedI;

    .line 59
    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    const-wide/16 v2, 0x1f40

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 61
    invoke-virtual {v0, v2, v3, v4}, Lio/reactivex/rxjava3/core/Observable;->take(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 62
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$s3XH-5SB9m__PDPRwzw4KsOsf60;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$s3XH-5SB9m__PDPRwzw4KsOsf60;

    .line 63
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 64
    invoke-static {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->firstOrError()Lio/reactivex/rxjava3/core/Single;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Single;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0

    .line 68
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 69
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAccessTokenExpired()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    new-array v2, v3, [Ljava/lang/Object;

    if-eqz v0, :cond_2

    const-string v3, "device is already logged in"

    goto :goto_1

    :cond_2
    const-string v3, "device Not logged in!"

    :goto_1
    aput-object v3, v2, v1

    const-string v1, "oauth -> %s"

    .line 70
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 44
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/RxManager;->shouldLogin(Lde/telekom/epub/business/TokenManager;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 45
    invoke-static {p0, p1, v0}, Lde/telekom/epub/business/rxnet/RxManager;->authFlow(ZZLde/telekom/epub/business/TokenManager;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    goto :goto_0

    .line 46
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->handleOngoingLogin()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    :goto_0
    sget-object p1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ySl30Wy0CLBsCklGMC2PF5FO7mA;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$ySl30Wy0CLBsCklGMC2PF5FO7mA;

    .line 47
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 38
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$UpC2fzXfU4HqvtxjmLwG2JIZi5c;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$UpC2fzXfU4HqvtxjmLwG2JIZi5c;

    .line 39
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$authFlow$5(Lde/telekom/epub/business/TokenManager;Ljava/lang/Integer;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x1

    .line 92
    sput-boolean p1, Lde/telekom/epub/business/rxnet/RxManager;->isLoginOngoing:Z

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/business/rxnet/RxManager;->lastCall:J

    .line 95
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "oauth -> re-login with refresh token!"

    .line 96
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 103
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getClientId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "client_id"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "grant_type"

    const-string v2, "refresh_token"

    .line 104
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlAccessToken()Ljava/lang/String;

    move-result-object p0

    .line 108
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    .line 109
    invoke-virtual {p1, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v1, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string v2, "User-Agent"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    invoke-static {p0, p1}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p1

    .line 113
    invoke-interface {p1, p0, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->postAuthenticationParams(Ljava/lang/String;Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$yvrmztbrl8nswUxs4IAhsH1JQa8;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$yvrmztbrl8nswUxs4IAhsH1JQa8;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    .line 98
    :cond_0
    sput-boolean v0, Lde/telekom/epub/business/rxnet/RxManager;->isLoginOngoing:Z

    .line 99
    new-instance p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    const-string p1, "refresh is not set."

    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$authFlow$6(Lde/telekom/epub/business/TokenManager;ZLde/telekom/epub/business/rxnet/auth/AccessTokenResult;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 118
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/business/TokenManager;->setAccessToken(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/business/TokenManager;->setRefreshToken(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getExpiresIn()I

    move-result p2

    invoke-virtual {p0, p2}, Lde/telekom/epub/business/TokenManager;->setExpiresIn(I)V

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 122
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 123
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->getBookshelfId(Z)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/TokenManager;->setBookshelfId(Ljava/lang/String;)V

    :cond_0
    new-array p0, p2, [Ljava/lang/Object;

    const-string p1, "oauth -> auth flow finished successfully, notify subscribers"

    .line 127
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 128
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p0

    new-instance p1, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;-><init>(Z)V

    .line 129
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    .line 130
    sput-boolean p2, Lde/telekom/epub/business/rxnet/RxManager;->isLoginOngoing:Z

    return-void
.end method

.method static synthetic lambda$authFlow$7(ZLjava/lang/Throwable;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 134
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 135
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/exceptions/BackendWrongUserException;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x193

    const/16 v2, 0x191

    const/16 v3, 0x190

    if-eqz v0, :cond_2

    .line 142
    check-cast p1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    check-cast p1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    .line 143
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v0

    if-eq v0, v3, :cond_1

    .line 144
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 145
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result p1

    if-ne p1, v1, :cond_5

    :cond_1
    if-eqz p0, :cond_5

    .line 147
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V

    goto :goto_1

    .line 150
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v4, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 151
    check-cast p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    .line 152
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getHttpReturnCode()I

    move-result v0

    if-eq v0, v3, :cond_3

    .line 153
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getHttpReturnCode()I

    move-result v0

    if-eq v0, v2, :cond_3

    .line 154
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getHttpReturnCode()I

    move-result p1

    if-ne p1, v1, :cond_5

    :cond_3
    if-eqz p0, :cond_5

    .line 156
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V

    goto :goto_1

    .line 136
    :cond_4
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    if-eqz p0, :cond_5

    .line 138
    new-instance p0, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lde/telekom/epub/business/commands/login/CommandLogout;->execute()V

    :cond_5
    :goto_1
    const/4 p0, 0x0

    new-array p1, p0, [Ljava/lang/Object;

    const-string v0, "oauth -> auth flow finished with errors, notify subscribers"

    .line 160
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 161
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;-><init>(Z)V

    .line 162
    invoke-virtual {p1, v0}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    .line 163
    sput-boolean p0, Lde/telekom/epub/business/rxnet/RxManager;->isLoginOngoing:Z

    return-void
.end method

.method static synthetic lambda$authFlow$8(Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 165
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleOngoingLogin$2(Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 59
    instance-of v0, p0, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;

    if-eqz v0, :cond_0

    check-cast p0, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;

    .line 60
    invoke-virtual {p0}, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;->isSuccessful()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 59
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleOngoingLogin$3(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "oauth -> login subscriber, waiting time expired!"

    .line 63
    invoke-static {v0, p0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$invokeAuth$1(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 49
    :cond_0
    new-instance p0, Lde/telekom/epub/business/exceptions/BackendException;

    const-string v0, "oauth -> #### authentication needed ####"

    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$invokeConnAuth$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 39
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$loginWithAuthorizationCode$10(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 172
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    const-string v0, "client_id"

    .line 173
    invoke-virtual {p4, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "grant_type"

    const-string v0, "authorization_code"

    .line 174
    invoke-virtual {p4, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "code"

    .line 175
    invoke-virtual {p4, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 176
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "scope"

    .line 177
    invoke-virtual {p4, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const-string p0, "redirect_uri"

    const-string p1, "epublishing://login"

    .line 179
    invoke-virtual {p4, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string p1, "Content-Type"

    const-string p2, "application/x-www-form-urlencoded"

    .line 182
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-object p1, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string p2, "User-Agent"

    invoke-virtual {p0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-static {p3, p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p0

    .line 186
    invoke-interface {p0, p3, p4}, Lde/telekom/epub/business/rxnet/ApiInterface;->postAuthenticationParams(Ljava/lang/String;Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance p1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$65dh5QSzaGu1ZBJZXIUOlOTBLyM;

    invoke-direct {p1, p3}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$65dh5QSzaGu1ZBJZXIUOlOTBLyM;-><init>(Ljava/lang/String;)V

    .line 187
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$loginWithAuthorizationCode$11(ZLde/telekom/epub/business/rxnet/auth/AccessTokenResult;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 192
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p0

    .line 193
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/business/TokenManager;->setAccessToken(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/business/TokenManager;->setRefreshToken(Ljava/lang/String;)V

    .line 195
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getExpiresIn()I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/TokenManager;->setExpiresIn(I)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$null$12(Ljava/lang/String;Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 218
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-static {p0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$null$4(Ljava/lang/String;Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 114
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-static {p0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$null$9(Ljava/lang/String;Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 187
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-static {p0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$revokeRefreshToken$13(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 205
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    .line 206
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 207
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getClientId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "client_id"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v1, "token"

    .line 208
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p0, "token_type"

    const-string v1, "refresh_token"

    .line 209
    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    .line 212
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v1, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string v2, "User-Agent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlRevokeTokenUrl()Ljava/lang/String;

    move-result-object p1

    .line 216
    invoke-static {p1, p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p0

    .line 217
    invoke-interface {p0, p1, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->postFormParams(Ljava/lang/String;Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance v0, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$kFJo-IGVn2nuWpHOyDqCwM9ZluM;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$kFJo-IGVn2nuWpHOyDqCwM9ZluM;-><init>(Ljava/lang/String;)V

    .line 218
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginWithAuthorizationCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;",
            ">;"
        }
    .end annotation

    .line 169
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;

    invoke-direct {v1, p1, p0, p2, p3}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$2ADwMDeXomJmLbckgc5xFUM7o2A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/business/rxnet/-$$Lambda$NTviMt8RWUCQ8-MAPViOBryk0mg;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$NTviMt8RWUCQ8-MAPViOBryk0mg;

    .line 189
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance p1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$MkHGXif6ITGkWM7Izjy5urrka3Q;

    invoke-direct {p1, p4}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$MkHGXif6ITGkWM7Izjy5urrka3Q;-><init>(Z)V

    .line 190
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/business/rxnet/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 198
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static previousLoginCompleted()Z
    .locals 5

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lde/telekom/epub/business/rxnet/RxManager;->lastCall:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static revokeRefreshToken(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$HRIwarh-zXOyf1Dl2m6AfAd9cRg;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/rxnet/-$$Lambda$RxManager$HRIwarh-zXOyf1Dl2m6AfAd9cRg;-><init>(Ljava/lang/String;)V

    .line 203
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/business/rxnet/-$$Lambda$fd1n-K6zaWe2FTK_ClB8EaKxjfU;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$fd1n-K6zaWe2FTK_ClB8EaKxjfU;

    .line 220
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/business/rxnet/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/rxnet/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 221
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static shouldLogin(Lde/telekom/epub/business/TokenManager;)Z
    .locals 3

    .line 76
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->previousLoginCompleted()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 77
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->isAccessTokenExpired()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "new login, refresh tokens"

    aput-object v1, v0, v2

    const-string v1, "oauth -> %s"

    .line 79
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    return p0
.end method
