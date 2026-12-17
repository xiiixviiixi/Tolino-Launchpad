.class public Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;
.super Ljava/lang/Object;
.source "CommandGetWifiAccessData.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Lde/telekom/epub/business/beans/BeanWifiAccessData;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private decrypAccessData(Lde/telekom/epub/business/beans/BeanWifiAccessData;)Lde/telekom/epub/business/beans/BeanWifiAccessData;
    .locals 3

    .line 122
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 124
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    .line 125
    invoke-virtual {v0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 127
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 128
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$1;)V

    .line 129
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->getEncryptedUserName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->decryptString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 130
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setUserName(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->getEncryptedPassword()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->decryptString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setPassword(Ljava/lang/String;)V

    return-object p1
.end method

.method private executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 140
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p2

    .line 141
    invoke-interface {p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 142
    invoke-virtual {p2, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    .line 143
    invoke-virtual {p2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lretrofit2/Response;

    .line 144
    invoke-virtual {p2}, Lretrofit2/Response;->code()I

    move-result v0

    .line 145
    invoke-static {p2}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p2

    .line 146
    invoke-static {v0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    return-object p2
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Lde/telekom/epub/business/beans/BeanWifiAccessData;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 153
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 154
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getWIFIAccessDataUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 155
    invoke-static {v1, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    .line 156
    new-instance v2, Lorg/apache/http/message/BasicHeader;

    const-string v3, "net_type"

    const-string v4, "telekom-hotspot"

    invoke-direct {v2, v3, v4}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseWifiAccessData(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanWifiAccessData;

    move-result-object v0

    .line 162
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;->decrypAccessData(Lde/telekom/epub/business/beans/BeanWifiAccessData;)Lde/telekom/epub/business/beans/BeanWifiAccessData;

    .line 163
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->getPassword()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/TokenManager;->setHotspotPW(Ljava/lang/String;)V

    .line 164
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->getUserName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/TokenManager;->setHotspotUserName(Ljava/lang/String;)V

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
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;->executeCommand()Lde/telekom/epub/business/beans/BeanWifiAccessData;

    move-result-object v0

    return-object v0
.end method
