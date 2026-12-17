.class public Lde/telekom/epub/business/NetworkManager;
.super Ljava/lang/Object;
.source "NetworkManager.java"


# static fields
.field private static final HTTPS_PREFIX:Ljava/lang/String; = "https"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAXIMUM_TIMESERVER_REQUESTS_PER_MINUTE:I = 0x3

.field private static final MINUTE:I = 0xea60

.field private static final THREAD_POOl:I = 0x3

.field private static boshCheck:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static counterTimeServerRequests:I

.field private static executor:Ljava/util/concurrent/ExecutorService;

.field private static googleCheck:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static isConnectedToBOSH:Z

.field private static isConnectedToInternet:Z

.field private static lastBOSHConnectionTimestamp:J

.field private static lastInternetConnectionTimestamp:J

.field private static lastTimeServerRequest:J

.field private static tolinoCheck:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 48
    const-class v0, Lde/telekom/epub/business/NetworkManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 49
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastBOSHConnectionTimestamp:J

    .line 50
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastInternetConnectionTimestamp:J

    const/4 v2, 0x0

    .line 51
    sput-boolean v2, Lde/telekom/epub/business/NetworkManager;->isConnectedToBOSH:Z

    .line 52
    sput-boolean v2, Lde/telekom/epub/business/NetworkManager;->isConnectedToInternet:Z

    const/4 v3, 0x3

    .line 54
    invoke-static {v3}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    sput-object v3, Lde/telekom/epub/business/NetworkManager;->executor:Ljava/util/concurrent/ExecutorService;

    .line 58
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastTimeServerRequest:J

    .line 60
    sput v2, Lde/telekom/epub/business/NetworkManager;->counterTimeServerRequests:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Z)V
    .locals 0

    .line 44
    invoke-static {p0}, Lde/telekom/epub/business/NetworkManager;->ensureSystemTimeSetting(Z)V

    return-void
.end method

.method private static checkConnection(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
        }
    .end annotation

    const/4 v0, 0x2

    if-eqz p0, :cond_1

    .line 72
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isLastBOSHCheckValidated()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-boolean p0, Lde/telekom/epub/business/NetworkManager;->isConnectedToBOSH:Z

    if-eqz p0, :cond_0

    .line 73
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p0

    if-ne p0, v0, :cond_3

    .line 74
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "CONNECTED TO BOSH (cached)"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    .line 77
    invoke-static {p0}, Lde/telekom/epub/business/NetworkManager;->doCheck(Z)V

    goto :goto_0

    .line 82
    :cond_1
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->isLastInternetConnectionCheckValidated()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-boolean p0, Lde/telekom/epub/business/NetworkManager;->isConnectedToInternet:Z

    if-eqz p0, :cond_2

    .line 83
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p0

    if-ne p0, v0, :cond_3

    .line 84
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "CONNECTED TO INTERNET (cached)"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 87
    invoke-static {p0}, Lde/telekom/epub/business/NetworkManager;->doCheck(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static checkNetworkConnection(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 103
    invoke-static {p0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    return-void
.end method

.method public static checkNetworkConnection(ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
        }
    .end annotation

    .line 120
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "--> start networkconnection check, should be wait if it is during a wifi connection: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    .line 126
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p1, :cond_4

    .line 132
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiver;->isTryingToConnect()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    sget-boolean p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isDuringWalledGardenLogin:Z

    if-eqz p1, :cond_4

    .line 135
    :cond_2
    :try_start_0
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_3

    .line 136
    sget-object p1, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v0, "wait, because its try to connect wifi"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const-wide/16 v0, 0x10cc

    .line 138
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 140
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 144
    :cond_4
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 150
    invoke-static {p0}, Lde/telekom/epub/business/NetworkManager;->checkConnection(Z)V

    .line 151
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 152
    sget-object p1, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "--> finished networkConnection Check, has internet!!! "

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_5
    new-instance p1, Lde/telekom/epub/business/NetworkManager$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/NetworkManager$1;-><init>(Z)V

    .line 161
    invoke-virtual {p1}, Lde/telekom/epub/business/NetworkManager$1;->start()V

    return-void

    .line 146
    :cond_6
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string p1, "--> finished networkconnection no Connection because wifi connection isn\'t established"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    new-instance p0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;-><init>()V

    throw p0

    .line 127
    :cond_7
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string p1, "--> finished networkconnection no Connection because wifi is disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    new-instance p0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static createConnection(Ljava/lang/String;)I
    .locals 7

    :try_start_0
    const-string v0, "https"

    .line 175
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    const-string v3, "GET"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    .line 176
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpsConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const-string v2, "GET"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x2328

    const/4 v6, 0x0

    move-object v0, p0

    .line 179
    invoke-static/range {v0 .. v6}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    :goto_0
    const/16 v0, 0x2328

    .line 183
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 184
    invoke-static {p0}, Lde/telekom/epub/business/http/HttpUtils;->getHttpStatusCode(Ljava/net/HttpURLConnection;)I

    move-result p0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 187
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 188
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static doCheck(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0xcc

    const-wide/16 v3, 0x2328

    const/4 v5, 0x2

    if-eqz p0, :cond_2

    .line 205
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v6

    invoke-virtual {v6}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getBoshPingURL()Ljava/lang/String;

    move-result-object v6

    .line 206
    new-instance v7, Ljava/util/concurrent/FutureTask;

    new-instance v8, Lde/telekom/epub/business/NetworkManager$2;

    invoke-direct {v8, v6}, Lde/telekom/epub/business/NetworkManager$2;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    sput-object v7, Lde/telekom/epub/business/NetworkManager;->boshCheck:Ljava/util/concurrent/FutureTask;

    .line 214
    sget-object v6, Lde/telekom/epub/business/NetworkManager;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v6, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 215
    sget-object v6, Lde/telekom/epub/business/NetworkManager;->boshCheck:Ljava/util/concurrent/FutureTask;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v3, v4, v7}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 216
    sput-boolean v0, Lde/telekom/epub/business/NetworkManager;->isConnectedToBOSH:Z

    .line 217
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_6

    .line 218
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CONNECTED TO BOSH"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 221
    :cond_0
    sput-boolean v1, Lde/telekom/epub/business/NetworkManager;->isConnectedToBOSH:Z

    .line 222
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_1

    .line 223
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "NOT CONNECTED TO BOSH"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    :cond_1
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw v0

    .line 229
    :cond_2
    new-instance v6, Ljava/util/concurrent/FutureTask;

    new-instance v7, Lde/telekom/epub/business/NetworkManager$3;

    invoke-direct {v7}, Lde/telekom/epub/business/NetworkManager$3;-><init>()V

    invoke-direct {v6, v7}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    sput-object v6, Lde/telekom/epub/business/NetworkManager;->googleCheck:Ljava/util/concurrent/FutureTask;

    .line 237
    sget-object v7, Lde/telekom/epub/business/NetworkManager;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v7, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 239
    new-instance v6, Ljava/util/concurrent/FutureTask;

    new-instance v7, Lde/telekom/epub/business/NetworkManager$4;

    invoke-direct {v7}, Lde/telekom/epub/business/NetworkManager$4;-><init>()V

    invoke-direct {v6, v7}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    sput-object v6, Lde/telekom/epub/business/NetworkManager;->tolinoCheck:Ljava/util/concurrent/FutureTask;

    .line 246
    sget-object v7, Lde/telekom/epub/business/NetworkManager;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v7, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 248
    sget-object v6, Lde/telekom/epub/business/NetworkManager;->googleCheck:Ljava/util/concurrent/FutureTask;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v3, v4, v7}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eq v6, v2, :cond_5

    sget-object v6, Lde/telekom/epub/business/NetworkManager;->tolinoCheck:Ljava/util/concurrent/FutureTask;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 249
    invoke-virtual {v6, v3, v4, v7}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_3

    goto :goto_0

    .line 255
    :cond_3
    sput-boolean v1, Lde/telekom/epub/business/NetworkManager;->isConnectedToInternet:Z

    .line 256
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_4

    .line 257
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "NOT CONNECTED TO INTERNET"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_4
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw v0

    .line 250
    :cond_5
    :goto_0
    sput-boolean v0, Lde/telekom/epub/business/NetworkManager;->isConnectedToInternet:Z

    .line 251
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_6

    .line 252
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CONNECTED TO INTERNET"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    :goto_1
    return-void

    :catch_0
    nop

    .line 274
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_7

    .line 275
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CONNECTION TIMEOUT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    :cond_7
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw v0

    :catch_1
    nop

    .line 269
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_8

    .line 270
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Interrupted Exception"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :cond_8
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw v0

    :catch_2
    nop

    .line 264
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ne v0, v5, :cond_9

    .line 265
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Execution Exception"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    :cond_9
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw v0
.end method

.method private static ensureSystemTimeSetting(Z)V
    .locals 8

    .line 283
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoTime()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 284
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsServerTimeRequested()Z

    move-result v0

    if-nez v0, :cond_4

    .line 286
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 289
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLastServerTimeRequested()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0x1b7740

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 290
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Not sending ntp request, cause the last attempt is less then 30 minutes ago!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 295
    :cond_0
    sget v2, Lde/telekom/epub/business/NetworkManager;->counterTimeServerRequests:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lde/telekom/epub/business/NetworkManager;->counterTimeServerRequests:I

    .line 296
    sget-wide v3, Lde/telekom/epub/business/NetworkManager;->lastTimeServerRequest:J

    sub-long v3, v0, v3

    const-wide/32 v5, 0xea60

    cmp-long v7, v3, v5

    if-lez v7, :cond_1

    .line 297
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastTimeServerRequest:J

    const/4 v0, 0x0

    .line 298
    sput v0, Lde/telekom/epub/business/NetworkManager;->counterTimeServerRequests:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-le v2, v0, :cond_3

    .line 301
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 302
    sget-object p0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "More than three requests within a minute: Blocked time server request to avoid too high load on server."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    .line 308
    :cond_3
    :goto_0
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;-><init>()V

    .line 310
    :try_start_0
    sget-object v1, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Sending ntp request!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->executeCommand()Ljava/lang/Void;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 313
    sget-object v1, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Network connection establish, but failed to request time from server. boshOnlyRequest: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 313
    invoke-static {v1, p0, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private static isLastBOSHCheckValidated()Z
    .locals 7

    .line 327
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 328
    sget-wide v2, Lde/telekom/epub/business/NetworkManager;->lastBOSHConnectionTimestamp:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x2bf20

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 329
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastBOSHConnectionTimestamp:J

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private static isLastInternetConnectionCheckValidated()Z
    .locals 7

    .line 343
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 344
    sget-wide v2, Lde/telekom/epub/business/NetworkManager;->lastInternetConnectionTimestamp:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x2bf20

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 345
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastInternetConnectionTimestamp:J

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isWalledGardenConnection()Z
    .locals 7

    .line 367
    sget-object v0, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isWalledGardenConnection()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 370
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "http://clients3.google.com/generate_204"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 371
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 372
    :try_start_1
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x4e20

    .line 373
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 374
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 375
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 376
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    .line 378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v3, 0xcc

    if-eq v1, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v2, :cond_1

    .line 384
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return v0

    :catch_0
    move-exception v1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v2

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    .line 380
    :goto_0
    :try_start_2
    sget-object v3, Lde/telekom/epub/business/NetworkManager;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Walled garden check - probably not a portal: exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_2

    .line 384
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return v0

    :catchall_1
    move-exception v0

    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 386
    :cond_3
    throw v0
.end method

.method public static resetInternetConnectinTimestamps()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 354
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastInternetConnectionTimestamp:J

    .line 355
    sput-wide v0, Lde/telekom/epub/business/NetworkManager;->lastBOSHConnectionTimestamp:J

    return-void
.end method
