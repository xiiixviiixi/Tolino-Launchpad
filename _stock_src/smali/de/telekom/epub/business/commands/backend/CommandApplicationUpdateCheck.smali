.class public Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;
.super Ljava/lang/Object;
.source "CommandApplicationUpdateCheck.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private updateResultListener:Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;

.field private withDictionaryCheck:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;)V
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;Z)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;Z)V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->updateResultListener:Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->withDictionaryCheck:Z

    .line 76
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->updateResultListener:Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;

    .line 77
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->withDictionaryCheck:Z

    return-void
.end method

.method private disableUpdateResumeOnChangedUpdateInfo(Lde/telekom/epub/business/beans/BeanUpdateInfo;)V
    .locals 7

    .line 108
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getMd5()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getAvailableUpdateVersion()Ljava/lang/String;

    move-result-object p1

    .line 110
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 111
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsUpdateResume()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 112
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateMd5()Ljava/lang/String;

    move-result-object v2

    .line 113
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateVersionName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v6, 0x1

    aput-object v3, v4, v6

    const-string v6, "existing update info: current md5 %s | current versionName %s"

    .line 114
    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 115
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    :cond_0
    invoke-virtual {v1, v5}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsUpdateResume(Z)V

    :cond_1
    return-void
.end method

.method private processResult(Lde/telekom/epub/business/beans/BeanUpdateInfo;Ljava/lang/String;)V
    .locals 3

    .line 171
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 172
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenUpdateCheckTimestamp(J)V

    .line 173
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateIndicator()I

    move-result v1

    if-nez v1, :cond_0

    .line 174
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->removeUpdateInformation()V

    goto :goto_0

    .line 176
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->disableUpdateResumeOnChangedUpdateInfo(Lde/telekom/epub/business/beans/BeanUpdateInfo;)V

    .line 178
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getAvailableUpdateVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpdateVersionName(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpdateUrl(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getMd5()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpdateMd5(Ljava/lang/String;)V

    .line 181
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateIndicator()I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpdateType(I)V

    .line 182
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->deleteUpdateRemoteStrings()V

    .line 183
    sget-object p1, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v0, "CHANGELOG_RESET_INFO"

    invoke-direct {p0, p2, v0, p1}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->storeUpdateInfoUiRemoteStrings(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)V

    .line 184
    sget-object p1, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v0, "CHANGELOG"

    invoke-direct {p0, p2, v0, p1}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->storeUpdateInfoUiRemoteStrings(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)V

    :goto_0
    return-void
.end method

.method private storeUpdateInfoUiRemoteStrings(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)V
    .locals 16

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const-string v2, "_"

    .line 199
    :try_start_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    .line 200
    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p1

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "initAppResponse"

    .line 201
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "config"

    .line 202
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    const-string v6, ""

    move-object v8, v6

    const/4 v7, 0x0

    .line 203
    :goto_0
    :try_start_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_6

    .line 204
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_5

    const-string v10, "key"

    .line 206
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 207
    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 208
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string/jumbo v12, "value"

    if-eqz v11, :cond_0

    .line 210
    :try_start_2
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 211
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    .line 213
    :cond_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "_DE"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 215
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 216
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_5

    move-object v8, v9

    goto :goto_4

    .line 220
    :cond_1
    invoke-virtual {v10, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 221
    array-length v11, v10

    add-int/lit8 v13, v3, 0x2

    const/4 v14, 0x1

    if-ne v11, v13, :cond_2

    const/4 v11, 0x1

    goto :goto_1

    :cond_2
    const/4 v11, 0x0

    .line 223
    :goto_1
    array-length v13, v10

    sub-int/2addr v13, v14

    if-eqz v11, :cond_3

    const/4 v15, 0x1

    goto :goto_2

    :cond_3
    const/4 v15, 0x0

    :goto_2
    sub-int/2addr v13, v15

    aget-object v13, v10, v13

    if-eqz v11, :cond_4

    array-length v11, v10

    sub-int/2addr v11, v14

    aget-object v10, v10, v11

    goto :goto_3

    :cond_4
    move-object v10, v6

    :goto_3
    invoke-static {v13, v10}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v10

    .line 225
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 223
    invoke-static {v10, v1, v9}, Lde/telekom/epub/business/DataFacade;->writeLocalizedRemoteString(Ljava/util/Locale;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)V

    :cond_5
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_6
    const-string v0, "de"

    .line 230
    invoke-static {v0, v6}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0, v1, v8}, Lde/telekom/epub/business/DataFacade;->writeLocalizedRemoteString(Ljava/util/Locale;Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 232
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error occured while parsing update json strings from BOSH"

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_5
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 127
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 130
    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->withDictionaryCheck:Z

    if-eqz v1, :cond_0

    .line 131
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;-><init>()V

    .line 132
    invoke-interface {v1}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 136
    :cond_0
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getVersionCheckUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 137
    invoke-static {v2, v3, v3}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v2

    const-string/jumbo v4, "update check request url: %s"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v3

    .line 138
    invoke-static {v4, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    invoke-static {v2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 141
    invoke-interface {v0, v1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 142
    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lretrofit2/Response;

    .line 144
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v2

    .line 145
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v0

    invoke-static {v0, v2, v1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-static {v2}, Lde/telekom/epub/business/parser/JsonParser;->parseApplicationUpdateInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanUpdateInfo;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateIndicator()I

    move-result v1

    if-eqz v1, :cond_2

    .line 148
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 149
    :cond_1
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendJsonException;

    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendJsonException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 151
    :cond_2
    :goto_0
    invoke-direct {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->processResult(Lde/telekom/epub/business/beans/BeanUpdateInfo;Ljava/lang/String;)V

    .line 152
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->updateResultListener:Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;

    if-eqz v1, :cond_3

    .line 153
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;->updateResultListener:Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;->onUpdateResultFinished(Lde/telekom/epub/business/beans/BeanUpdateInfo;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception v0

    .line 156
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 166
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
