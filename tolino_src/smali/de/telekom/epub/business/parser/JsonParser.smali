.class public Lde/telekom/epub/business/parser/JsonParser;
.super Ljava/lang/Object;
.source "JsonParser.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final BOSH_CONFIG_RENDERING_ENGINE_READIUM:I = 0x2

.field public static final BOSH_CONFIG_RENDERING_ENGINE_RMSDK:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkResponseInfo(Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendResponseException;
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "message"

    .line 59
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "serviceName"

    .line 60
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "responseStatus"

    .line 61
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    return-void

    .line 64
    :cond_1
    new-instance v2, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v2, p0, v0, v1}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw v2
.end method

.method public static getContentSourceTypesRaw(Ljava/lang/String;Ljava/util/List;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_1

    .line 215
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 216
    invoke-static {p1}, Lde/telekom/epub/business/types/ContentSourceType;->fromString(Ljava/lang/String;)Lde/telekom/epub/business/types/ContentSourceType;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 218
    invoke-virtual {p1}, Lde/telekom/epub/business/types/ContentSourceType;->getType()I

    move-result p1

    add-int/2addr v0, p1

    goto :goto_0

    .line 222
    :cond_1
    invoke-static {p0}, Lde/telekom/epub/business/types/ContentSourceType;->fromString(Ljava/lang/String;)Lde/telekom/epub/business/types/ContentSourceType;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 224
    invoke-virtual {p0}, Lde/telekom/epub/business/types/ContentSourceType;->getType()I

    move-result v0

    :cond_2
    return v0
.end method

.method public static getPublicationType(Ljava/lang/String;)I
    .locals 1

    const-string v0, ""

    .line 77
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "EBOOK"

    .line 78
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x3

    goto :goto_0

    :cond_0
    const-string v0, "EMAGAZINE"

    .line 80
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    const-string v0, "EPAPER"

    .line 82
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const-string v0, "EDATA"

    .line 84
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method private static getWifiAccessData(Lorg/json/JSONObject;)Lde/telekom/epub/business/beans/BeanWifiAccessData;
    .locals 9

    .line 93
    new-instance v0, Lde/telekom/epub/business/beans/BeanWifiAccessData;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanWifiAccessData;-><init>()V

    const-string/jumbo v1, "username"

    .line 94
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "password"

    .line 95
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "ssid"

    .line 96
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "login_type"

    .line 97
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "valid_date"

    .line 99
    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p0, v5, v7

    if-nez p0, :cond_0

    .line 102
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    const/16 v5, 0xa

    const/4 v6, 0x6

    .line 103
    invoke-virtual {p0, v5, v6}, Ljava/util/Calendar;->add(II)V

    .line 104
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    .line 107
    :cond_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setEncryptedUserName(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setEncryptedPassword(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setSsid(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v0, v4}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setLoginType(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanWifiAccessData;->setExpirationDate(J)V

    return-object v0
.end method

.method public static parseAccessTokenResponse(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string v0, "access_token"

    .line 130
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 132
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "error"

    .line 134
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 135
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Access Token was not received, instead we got the error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 139
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static parseAndSetResellerConfigurationTimestamp(Ljava/lang/String;)V
    .locals 1

    .line 147
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "resellerConfigResponse"

    .line 148
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "last_modified"

    .line 152
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 153
    invoke-static {p0}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->setResellerConfigurationTimestamp(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Unable to set a timestamp for the resteller configuraiton due to a json parse exception"

    .line 155
    invoke-static {v0, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static parseAndSetResellerConfigurationTimestampNew(Ljava/lang/String;)V
    .locals 1

    .line 163
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "lastModified"

    .line 164
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 165
    invoke-static {p0}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->setResellerConfigurationTimestamp(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Unable to set a timestamp for the resteller configuraiton due to a json parse exception"

    .line 167
    invoke-static {v0, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static parseApplicationUpdateInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanUpdateInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 186
    new-instance v0, Lde/telekom/epub/business/beans/BeanUpdateInfo;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanUpdateInfo;-><init>()V

    .line 187
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "initAppResponse"

    .line 188
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string/jumbo v1, "update"

    .line 189
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 190
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->setUpdateIndicator(I)V

    const-string/jumbo v1, "updateVersion"

    .line 191
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 192
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->setAvailableUpdateVersion(Ljava/lang/String;)V

    const-string v1, "config"

    .line 193
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 194
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 195
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "key"

    .line 197
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "DOWNLOAD_URL"

    .line 198
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string/jumbo v5, "value"

    if-eqz v4, :cond_0

    .line 199
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 200
    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->setUpdateUrl(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const-string v4, "DOWNLOAD_FILE_MD5"

    .line 201
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 202
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 203
    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->setMd5(Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static parseAsterixInfo(Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 547
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 550
    :cond_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 551
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "SubscriptionInfo"

    .line 552
    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "id"

    .line 554
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string v0, "reseller_id"

    .line 555
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string/jumbo v0, "subscriptionModel"

    .line 556
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v6, "name"

    .line 557
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v7, "start"

    .line 558
    invoke-virtual {p0, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string v9, "end"

    .line 559
    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 561
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v2, "_id"

    invoke-virtual {v1, v2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 562
    invoke-virtual {v1, v6, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string/jumbo v0, "startDate"

    invoke-virtual {v1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-wide/16 v2, 0x0

    cmp-long p0, v9, v2

    if-eqz p0, :cond_1

    .line 565
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v0, "endDate"

    invoke-virtual {v1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 567
    :cond_1
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v0, "resellerId"

    invoke-virtual {v1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-object v1

    :cond_2
    return-object v0
.end method

.method public static parseDictionaryList(Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    move-object/from16 v0, p0

    if-eqz v0, :cond_5

    .line 236
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "dictionaryListResponse"

    .line 237
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "dictionaryEntries"

    .line 238
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 242
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 243
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    .line 246
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v5, "download_url"

    .line 248
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 249
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "id"

    const-wide/16 v7, -0x1

    .line 250
    invoke-virtual {v4, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-string v6, "filename"

    .line 251
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "file_sha1"

    .line 252
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "file_size"

    .line 253
    invoke-virtual {v4, v12, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    const-string v14, "language_from"

    .line 254
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "language_to"

    .line 255
    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "last_modified"

    move/from16 p0, v2

    move v15, v3

    const-wide/16 v2, -0x1

    .line 256
    invoke-virtual {v4, v8, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 258
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 259
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v9, "dictionaryId"

    invoke-virtual {v4, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v8, "downloadUrl"

    .line 260
    invoke-virtual {v4, v8, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "fileNameUnpacked"

    .line 261
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "checksum"

    .line 262
    invoke-virtual {v4, v5, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "downloadFileSize"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 264
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v14, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "languageOne"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "languageTwo"

    if-nez v5, :cond_2

    const-string v5, "null"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 268
    :cond_1
    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_1
    const-string v5, ""

    .line 266
    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    :goto_2
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "lastModified"

    invoke-virtual {v4, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 271
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    move/from16 p0, v2

    move v15, v3

    :goto_3
    add-int/lit8 v3, v15, 0x1

    move/from16 v2, p0

    goto/16 :goto_0

    :cond_4
    return-object v1

    .line 234
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "result string argument has to be non null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public static parseExpiresInResponse(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 448
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "expires_in"

    const/4 v1, 0x0

    .line 449
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 451
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static parseFirstTimeUsageCountries(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 284
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 285
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "resellerCountryResponse"

    .line 286
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "resellerCountryGroups"

    .line 287
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 288
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 291
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v2, "resellerCountries"

    .line 293
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 294
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 295
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "languageTag"

    .line 296
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "countryCode"

    .line 297
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 298
    new-instance v4, Lde/telekom/epub/business/beans/BeanCountryFtu;

    invoke-direct {v4, v2, v3}, Lde/telekom/epub/business/beans/BeanCountryFtu;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method public static parseFirstTimeUsageCountriesRebrandableFlag(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 307
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "resellerCountryResponse"

    .line 308
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "rebrandable"

    const/4 v1, 0x0

    .line 309
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static parseFirstTimeUsageResellers(Ljava/lang/String;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 314
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 315
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "resellerSelectionResponse"

    .line 317
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "resellerSelection"

    .line 318
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p0

    .line 322
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    .line 324
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 326
    new-instance v5, Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {v5}, Lde/telekom/epub/business/beans/BeanResellerFtu;-><init>()V

    const-string v6, "resellerId"

    .line 327
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setId(I)V

    const-string v6, "resellerName"

    .line 328
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setName(Ljava/lang/String;)V

    const-string v6, "logo"

    .line 329
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setLogoUrl(Ljava/lang/String;)V

    const-string/jumbo v6, "showPromotion"

    const/4 v7, 0x1

    .line 331
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v5, v6}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setShowPromotion(Z)V

    const-string v6, "descriptions"

    .line 332
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 333
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_3

    .line 334
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    .line 335
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v6, :cond_2

    .line 337
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_1

    const-string v10, "description"

    .line 339
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 340
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    .line 341
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 345
    :cond_2
    invoke-virtual {v5, v7}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setResellerDescription(Ljava/util/List;)V

    .line 347
    :cond_3
    invoke-interface {p0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method public static parseHandshakeResellers(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanHandshakeReseller;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 363
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 364
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "resellerListResponse"

    .line 366
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "resellers"

    .line 367
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 371
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 373
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 375
    new-instance v4, Lde/telekom/epub/business/beans/BeanHandshakeReseller;

    invoke-direct {v4}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;-><init>()V

    const-string v5, "reseller_id"

    .line 376
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setId(I)V

    const-string v5, "reseller_name"

    .line 377
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setName(Ljava/lang/String;)V

    const-string v5, "reseller_connected"

    .line 378
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setConnected(Z)V

    const-string v5, "reseller_logo"

    .line 379
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setLogoUrl(Ljava/lang/String;)V

    .line 380
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public static parseHardwareRegistrationUpdateInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 397
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "initAppResponse"

    .line 398
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "deviceKey"

    .line 399
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "userId"

    .line 400
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 401
    new-instance v1, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;-><init>()V

    .line 402
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->setDeviceKey(Ljava/lang/String;)V

    .line 403
    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->setUserId(Ljava/lang/String;)V

    return-object v1
.end method

.method public static parseRefreshTokenResponse(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string v0, "refresh_token"

    .line 422
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 423
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 424
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "error"

    .line 426
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 427
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Access Token was not received, instead we got the error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 431
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static parseSyncConflicts(Ljava/util/List;Lde/telekom/epub/business/parser/SyncInfoContentValues;Lde/telekom/epub/business/beans/BeanDeliverable;Z)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;",
            ">;",
            "Lde/telekom/epub/business/parser/SyncInfoContentValues;",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v0, p1

    if-eqz p0, :cond_1d

    .line 634
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 637
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/publications/"

    invoke-static {v2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(.*?)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-static {v2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 638
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const-string v3, ""

    .line 639
    invoke-virtual {v1, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 641
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;

    if-eqz v4, :cond_1

    .line 645
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->getServerState()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    move-result-object v5

    .line 646
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->getClientState()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    move-result-object v6

    .line 647
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->getServerInfo()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;

    move-result-object v7

    .line 648
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->getClientInfo()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;

    move-result-object v8

    const/4 v9, 0x0

    .line 652
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getPath()Ljava/lang/String;

    move-result-object v10

    .line 653
    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 654
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_2

    .line 655
    invoke-virtual {v1, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 658
    :cond_2
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getValue()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    move-result-object v11

    .line 659
    invoke-virtual {v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getValue()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    move-result-object v13

    .line 661
    invoke-virtual {v10, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v14

    add-int/2addr v14, v12

    .line 662
    invoke-virtual {v10, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, -0x1

    if-eqz p3, :cond_8

    if-eqz p2, :cond_8

    .line 664
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    const-string v12, "bookmark"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 668
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getRevision()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setRevision(Ljava/lang/String;)V

    .line 669
    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lde/telekom/epub/business/http/MergeConflictManager;->setId(J)V

    .line 670
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getProgress()Ljava/lang/Float;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 671
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getProgress()Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    .line 672
    :goto_1
    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setProgress(F)V

    .line 676
    :try_start_0
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getCurrentPosition()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "-1"

    if-eqz v5, :cond_4

    .line 677
    :try_start_1
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getCurrentPosition()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_4
    move-object v5, v6

    .line 676
    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 678
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getLastPosition()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 679
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getLastPosition()Ljava/lang/String;

    move-result-object v6

    .line 678
    :cond_5
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    const/4 v5, -0x1

    const/4 v6, -0x1

    :goto_3
    if-eq v5, v15, :cond_6

    if-eq v6, v15, :cond_6

    .line 685
    invoke-static {v5}, Lde/telekom/epub/business/http/MergeConflictManager;->setCurrentPage(I)V

    .line 686
    invoke-static {v6}, Lde/telekom/epub/business/http/MergeConflictManager;->setPageCount(I)V

    goto :goto_4

    .line 689
    :cond_6
    invoke-static {v9, v4}, Lde/telekom/epub/business/DataFacade;->recalculateCurrentPage(Ljava/lang/String;F)I

    move-result v4

    if-eq v4, v15, :cond_7

    .line 691
    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setCurrentPage(I)V

    .line 694
    :cond_7
    :goto_4
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getModified()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Lde/telekom/epub/business/http/MergeConflictManager;->setModified(J)V

    .line 695
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getPosition()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setPosition(Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 696
    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setConflictValid(Z)V

    .line 697
    invoke-static {v4}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    goto/16 :goto_0

    .line 700
    :cond_8
    invoke-virtual {v7}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;->getModified()Ljava/lang/Long;

    move-result-object v10

    const-wide/16 v16, 0x0

    if-eqz v10, :cond_9

    .line 701
    invoke-virtual {v7}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;->getModified()Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    goto :goto_5

    :cond_9
    move-wide/from16 v18, v16

    .line 702
    :goto_5
    invoke-virtual {v8}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;->getModified()Ljava/lang/Long;

    move-result-object v7

    if-eqz v7, :cond_a

    .line 703
    invoke-virtual {v8}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;->getModified()Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    :cond_a
    cmp-long v7, v18, v16

    if-ltz v7, :cond_b

    .line 709
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getOp()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    .line 713
    :cond_b
    invoke-virtual {v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getOp()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    .line 714
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v7}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDirty(Ljava/lang/Integer;)V

    .line 715
    invoke-static {v6}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    move-object v11, v13

    :goto_6
    if-eqz v14, :cond_c

    .line 717
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    .line 718
    invoke-virtual {v11, v14}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setId(Ljava/lang/String;)V

    .line 720
    :cond_c
    invoke-virtual {v11, v9}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 721
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    .line 722
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, -0x37b5077c

    const/4 v8, 0x2

    if-eq v6, v7, :cond_f

    const v7, 0x178a1

    if-eq v6, v7, :cond_e

    const v7, 0x413cb2b4

    if-eq v6, v7, :cond_d

    goto :goto_7

    :cond_d
    const-string v6, "replace"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v15, 0x1

    goto :goto_7

    :cond_e
    const-string v6, "add"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v15, 0x0

    goto :goto_7

    :cond_f
    const-string v6, "remove"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v15, 0x2

    :cond_10
    :goto_7
    if-eqz v15, :cond_19

    const/4 v5, 0x1

    if-eq v15, v5, :cond_15

    if-eq v15, v8, :cond_11

    goto/16 :goto_0

    .line 746
    :cond_11
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isBookmark()Z

    move-result v5

    if-eqz v5, :cond_12

    .line 747
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 748
    :cond_12
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isDogear()Z

    move-result v5

    if-eqz v5, :cond_13

    .line 749
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveDogear(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 750
    :cond_13
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isComment()Z

    move-result v5

    if-eqz v5, :cond_14

    .line 751
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 752
    :cond_14
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isTag()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 753
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 735
    :cond_15
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isBookmark()Z

    move-result v5

    if-eqz v5, :cond_16

    .line 736
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 737
    :cond_16
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isDogear()Z

    move-result v5

    if-eqz v5, :cond_17

    .line 738
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceDogear(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 739
    :cond_17
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isComment()Z

    move-result v5

    if-eqz v5, :cond_18

    .line 740
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 741
    :cond_18
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isTag()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 742
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 724
    :cond_19
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isBookmark()Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 725
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 726
    :cond_1a
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isDogear()Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 727
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddDogear(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 728
    :cond_1b
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isComment()Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 729
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 730
    :cond_1c
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;->isTag()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 731
    invoke-virtual {v11}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v0, v4}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    :cond_1d
    :goto_8
    return-void
.end method

.method public static parseSyncInfo(Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/String;)Lde/telekom/epub/business/parser/SyncInfoContentValues;
    .locals 6

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    .line 597
    sget-boolean v1, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 600
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "response from server = %s"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 602
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getRevision()Ljava/lang/String;

    move-result-object v2

    .line 604
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getConflicts()Ljava/util/List;

    move-result-object v3

    .line 605
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;->getPatches()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 607
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    if-gtz v5, :cond_3

    :cond_1
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    if-eqz p3, :cond_4

    .line 608
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    if-nez v1, :cond_4

    return-object v0

    .line 611
    :cond_4
    new-instance p3, Lde/telekom/epub/business/parser/SyncInfoContentValues;

    invoke-direct {p3}, Lde/telekom/epub/business/parser/SyncInfoContentValues;-><init>()V

    .line 612
    invoke-virtual {p3, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->setBookshelfRevision(Ljava/lang/String;)V

    .line 614
    invoke-static {v3, p3, p0, p1}, Lde/telekom/epub/business/parser/JsonParser;->parseSyncConflicts(Ljava/util/List;Lde/telekom/epub/business/parser/SyncInfoContentValues;Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 615
    invoke-static {p2, p3}, Lde/telekom/epub/business/parser/JsonParser;->parseSyncPatches(Ljava/util/List;Lde/telekom/epub/business/parser/SyncInfoContentValues;)V

    return-object p3

    :cond_5
    :goto_1
    return-object v0
.end method

.method private static parseSyncPatches(Ljava/util/List;Lde/telekom/epub/business/parser/SyncInfoContentValues;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;",
            ">;",
            "Lde/telekom/epub/business/parser/SyncInfoContentValues;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_15

    .line 763
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 766
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/publications/"

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "(.*?)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 767
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v2, ""

    .line 768
    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 770
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    if-eqz v2, :cond_1

    .line 772
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getOp()Ljava/lang/String;

    move-result-object v3

    .line 773
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 775
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->getValue()Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;

    move-result-object v5

    .line 776
    invoke-virtual {v4, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    add-int/2addr v6, v7

    .line 777
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 778
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setId(Ljava/lang/String;)V

    .line 781
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 782
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    .line 783
    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v6

    .line 787
    :goto_1
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->isDogears()Z

    move-result v7

    const-string v8, "replace"

    const-string v9, "add"

    if-eqz v7, :cond_7

    if-eqz v4, :cond_4

    .line 789
    invoke-virtual {v5, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 790
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 791
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    move-object v2, v6

    :goto_2
    invoke-virtual {v5, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    :cond_4
    if-eqz v3, :cond_5

    .line 793
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 795
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddDogear(Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_5
    if-eqz v3, :cond_6

    .line 796
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 797
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceDogear(Landroid/content/ContentValues;)V

    goto :goto_0

    .line 799
    :cond_6
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 800
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    .line 801
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForDogearJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveDogear(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 803
    :cond_7
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->isBookmark()Z

    move-result v7

    if-eqz v7, :cond_b

    .line 804
    invoke-virtual {v5, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 805
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 806
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v6

    :cond_8
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    if-eqz v3, :cond_9

    .line 807
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 808
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    :cond_9
    if-eqz v3, :cond_a

    .line 809
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 810
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 812
    :cond_a
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForBookmarkJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveBookmark(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 814
    :cond_b
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->isComments()Z

    move-result v7

    if-eqz v7, :cond_10

    if-eqz v4, :cond_d

    .line 816
    invoke-virtual {v5, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 817
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 818
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_c
    move-object v2, v6

    :goto_3
    invoke-virtual {v5, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    :cond_d
    if-eqz v3, :cond_e

    .line 820
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 821
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    :cond_e
    if-eqz v3, :cond_f

    .line 822
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 823
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 825
    :cond_f
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 826
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    .line 827
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCommentJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveComment(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 829
    :cond_10
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;->isTags()Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz v4, :cond_12

    .line 831
    invoke-virtual {v5, v4}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 832
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getDeliverableByUuid(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 833
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_11
    move-object v2, v6

    :goto_4
    invoke-virtual {v5, v2}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    :cond_12
    if-eqz v3, :cond_13

    .line 835
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 836
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putAddCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    :cond_13
    if-eqz v3, :cond_14

    .line 837
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 840
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putReplaceCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    .line 842
    :cond_14
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setUuid(Ljava/lang/String;)V

    .line 843
    invoke-virtual {v5, v6}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->setDeliverableId(Ljava/lang/String;)V

    .line 844
    invoke-virtual {v5}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;->getContentValuesForCollectionJsonObject()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/telekom/epub/business/parser/SyncInfoContentValues;->putRemoveCollection(Landroid/content/ContentValues;)V

    goto/16 :goto_0

    :cond_15
    :goto_5
    return-void
.end method

.method public static parseUploadResponse(Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string/jumbo v0, "title"

    const-string v1, "deliverableId"

    .line 466
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 468
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "metadata"

    .line 469
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 471
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "inventoryUuid"

    .line 472
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 473
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 474
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "uuid"

    .line 475
    invoke-virtual {v2, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "format"

    .line 479
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 480
    invoke-static {v1}, Lde/telekom/epub/business/types/DocumentType;->fromMimeType(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v3, "contentFormat"

    .line 482
    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 484
    :cond_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 485
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "author"

    .line 490
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 491
    invoke-static {p0}, Lde/telekom/epub/utils/Utils;->isAuthorNameSetValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "name"

    .line 492
    invoke-virtual {v2, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v2

    :catch_0
    move-exception p0

    .line 507
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static parseUserId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 520
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "initAppResponse"

    .line 521
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string/jumbo v0, "userId"

    .line 522
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseWifiAccessData(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanWifiAccessData;
    .locals 3

    .line 533
    new-instance v0, Lde/telekom/epub/business/beans/BeanWifiAccessData;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanWifiAccessData;-><init>()V

    .line 535
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "netdataResponse"

    .line 536
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 537
    invoke-static {p0}, Lde/telekom/epub/business/parser/JsonParser;->getWifiAccessData(Lorg/json/JSONObject;)Lde/telekom/epub/business/beans/BeanWifiAccessData;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error occured while parsing the WIFI access data."

    .line 539
    invoke-static {v2, v1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 540
    invoke-static {p0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-object v0
.end method
