.class public Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;
.super Ljava/lang/Object;
.source "CommandHardwareRegistration.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private clearMismatchingContent()V
    .locals 2

    .line 59
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectContentPathsOfEncryptedContents()Ljava/util/List;

    move-result-object v0

    .line 60
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 61
    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->clearTable()V

    return-void
.end method

.method private executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 145
    invoke-static {v0, v1, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0

    .line 147
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 148
    invoke-interface {v0, p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->post(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 149
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 150
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lretrofit2/Response;

    .line 151
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    .line 152
    invoke-static {p1}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p1

    .line 153
    invoke-static {v0, p1, p2}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method private handleNewDeviceKey(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 127
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/TokenManager;->setDeviceKey(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/TokenManager;->setUserId(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 133
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->getBookshelfId(Z)Ljava/lang/String;

    move-result-object p2

    .line 134
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/TokenManager;->setBookshelfId(Ljava/lang/String;)V

    .line 135
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefIsLoggedOutDevice()V

    .line 138
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 139
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;->clearMismatchingContent()V

    :cond_0
    return-void

    .line 125
    :cond_1
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendException;

    const-string p2, "register hardware: no device key!"

    invoke-direct {p1, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    throw p1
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

    const/4 v0, 0x1

    .line 85
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 87
    :try_start_0
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;-><init>(Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$1;)V

    .line 88
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;->hardwareName:Ljava/lang/String;

    .line 89
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getRegisterHardwareUrl()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    :try_start_1
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 97
    :catch_0
    :try_start_2
    new-instance v2, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 98
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setDontSetBookshelfId()V

    .line 99
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 101
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 109
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseHardwareRegistrationUpdateInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;->handleNewDeviceKey(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 105
    :cond_0
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": got no response for hardware register request!"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v0

    .line 113
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 163
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
