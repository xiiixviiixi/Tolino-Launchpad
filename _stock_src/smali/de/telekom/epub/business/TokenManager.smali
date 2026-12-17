.class public final Lde/telekom/epub/business/TokenManager;
.super Ljava/lang/Object;
.source "TokenManager.java"


# static fields
.field private static final APP_ID:Ljava/lang/String; = "EPUB"

.field private static final INSTANCE:Lde/telekom/epub/business/TokenManager;

.field private static final KEY_BOOKSHELF_ID:Ljava/lang/String; = "bookshelfId"

.field private static final KEY_DEVICE_KEY:Ljava/lang/String; = "device_key"

.field private static final KEY_HOTSPOT_USERNAME:Ljava/lang/String; = "PREFS_HOTSPOT_LOGIN_NAME"

.field private static final KEY_REFRESH_TOKEN:Ljava/lang/String; = "refreshToken"

.field private static final KEY_USER_ID:Ljava/lang/String; = "userId"

.field private static final Key_HOTSPOT_PASSWORD:Ljava/lang/String; = "PREFS_HOTSPOT_PASSWORD"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PROPERTIES_FILENAME:Ljava/lang/String; = "epub.properties"

.field public static final SKOTI_INVALID_REG_MILLIS:J = -0x1L

.field private static final SKOTI_REGISTER_TIMESTAMP:Ljava/lang/String; = "skotiRegisterTimestamp"


# instance fields
.field private accessToken:Ljava/lang/String;

.field private accessTokenExpiresInSeconds:J

.field private accessTokenRefreshTimeSeconds:J

.field private bookshelfId:Ljava/lang/String;

.field private deviceKey:Ljava/lang/String;

.field private final encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

.field private hotspotPW:Ljava/lang/String;

.field private hotspotUserName:Ljava/lang/String;

.field private jSessionId:Ljava/lang/String;

.field private refreshToken:Ljava/lang/String;

.field private skotiRegisterTimestamp:J

.field private userId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lde/telekom/epub/business/TokenManager;

    invoke-direct {v0}, Lde/telekom/epub/business/TokenManager;-><init>()V

    sput-object v0, Lde/telekom/epub/business/TokenManager;->INSTANCE:Lde/telekom/epub/business/TokenManager;

    .line 36
    const-class v0, Lde/telekom/epub/business/TokenManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lde/telekom/epub/utils/EncryptedProperties;

    .line 47
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "EPUB"

    const-string v3, "epub.properties"

    invoke-direct {v0, v2, v1, v3}, Lde/telekom/epub/utils/EncryptedProperties;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, ""

    .line 50
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    .line 51
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    .line 52
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    .line 53
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 54
    iput-wide v2, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    .line 55
    iput-wide v2, p0, Lde/telekom/epub/business/TokenManager;->accessTokenRefreshTimeSeconds:J

    .line 56
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    .line 57
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    .line 58
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    .line 60
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->jSessionId:Ljava/lang/String;

    const-string v2, "device_key"

    .line 64
    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 66
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    .line 68
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v2, "refreshToken"

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 70
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    const-string v0, "REFRESH_TOKEN_LOG"

    const-string v2, "refreshToken is null set empty"

    .line 71
    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string/jumbo v2, "userId"

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 75
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    .line 77
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v2, "PREFS_HOTSPOT_LOGIN_NAME"

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 79
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    .line 81
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v2, "PREFS_HOTSPOT_PASSWORD"

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 83
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    .line 85
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v2, "bookshelfId"

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 87
    iput-object v1, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    .line 90
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string/jumbo v1, "skotiRegisterTimestamp"

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/EncryptedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    const-wide/16 v0, -0x1

    .line 92
    iput-wide v0, p0, Lde/telekom/epub/business/TokenManager;->skotiRegisterTimestamp:J

    goto :goto_0

    .line 94
    :cond_6
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/business/TokenManager;->skotiRegisterTimestamp:J

    :goto_0
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/business/TokenManager;
    .locals 1

    .line 43
    sget-object v0, Lde/telekom/epub/business/TokenManager;->INSTANCE:Lde/telekom/epub/business/TokenManager;

    return-object v0
.end method

.method private persistUserId(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    .line 218
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string/jumbo v1, "userId"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    return-void
.end method


# virtual methods
.method public deleteOAuthTokensOnly()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 103
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteOAuthTokenOnly(): "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    .line 104
    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    const-string v1, "REFRESH_TOKEN_LOG"

    const-string v2, "refreshToken set empty oauthTokensOnly"

    .line 105
    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v1, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    iget-object v2, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    const-string v3, "refreshToken"

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iput-object v0, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    .line 108
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    return-void
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 3

    .line 113
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Access Token: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getBookshelfId()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceKey()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    return-object v0
.end method

.method public getExpiresIn()J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 272
    iget-wide v1, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "oauth -> access token, expires in %d seconds"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 273
    iget-wide v0, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    return-wide v0
.end method

.method public getHotspotPW()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    return-object v0
.end method

.method public getHotspotUserName()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    return-object v0
.end method

.method public getRefreshToken()Ljava/lang/String;
    .locals 2

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRefreshToken: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "REFRESH_TOKEN_LOG"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    return-object v0
.end method

.method public getSkotiRegisterTimestamp()J
    .locals 2

    .line 142
    iget-wide v0, p0, Lde/telekom/epub/business/TokenManager;->skotiRegisterTimestamp:J

    return-wide v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 3

    .line 152
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "userId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public getjSessionId()Ljava/lang/String;
    .locals 1

    .line 364
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->jSessionId:Ljava/lang/String;

    return-object v0
.end method

.method public hasHotspotCredentials()Z
    .locals 1

    .line 162
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasRefreshToken()Z
    .locals 2

    .line 167
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAccessTokenExpired()Z
    .locals 9

    .line 189
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/business/TokenManager;->accessTokenRefreshTimeSeconds:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    cmp-long v8, v2, v4

    if-eqz v8, :cond_1

    .line 190
    iget-wide v2, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    cmp-long v8, v2, v4

    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_2

    .line 191
    iget-wide v3, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    cmp-long v5, v0, v3

    if-ltz v5, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    if-nez v2, :cond_3

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 193
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    iget-wide v0, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v7

    const-string v0, "oauth -> access_token spent time: %d / %d seconds"

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    new-array v0, v7, [Ljava/lang/Object;

    .line 195
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v6

    const-string v1, "oauth -> is access token expired: %b"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public isAuthenticated()Z
    .locals 2

    .line 177
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public persistData()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    invoke-virtual {v0}, Lde/telekom/epub/utils/EncryptedProperties;->clearKey()V

    .line 209
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    invoke-virtual {v0}, Lde/telekom/epub/utils/EncryptedProperties;->save()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 211
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendException;

    const-string v2, "Could not write to encrypted properties"

    invoke-direct {v1, v2, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeAdobeIdProperty()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 244
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "adobeId"

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/EncryptedProperties;->removeProperty(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    .line 246
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "succesfully removed adobeId property"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public removeFacebookAccessTokenProperty()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "facebook_access_token"

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/EncryptedProperties;->removeProperty(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    .line 232
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "succesfully removed facebook token property"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public resetUserId()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string v0, ""

    .line 251
    invoke-direct {p0, v0}, Lde/telekom/epub/business/TokenManager;->persistUserId(Ljava/lang/String;)V

    return-void
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 259
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->accessToken:Ljava/lang/String;

    .line 260
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TokenManager.setAccessToken to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 257
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter stsToken has to be non null or empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setBookshelfId(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-nez p1, :cond_0

    const-string p1, ""

    .line 338
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 339
    :cond_1
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->bookshelfId:Ljava/lang/String;

    .line 340
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "bookshelfId"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    :cond_2
    return-void
.end method

.method public setDeviceKey(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 290
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 291
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->deviceKey:Ljava/lang/String;

    .line 292
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "device_key"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    :cond_1
    return-void

    .line 288
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter deviceKey has to be non null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setExpiresIn(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    int-to-long v0, p1

    .line 265
    iput-wide v0, p0, Lde/telekom/epub/business/TokenManager;->accessTokenExpiresInSeconds:J

    .line 266
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/business/TokenManager;->accessTokenRefreshTimeSeconds:J

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 267
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "oauth -> TokenManager.setExpiresIn to %d seconds"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setHotspotPW(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 302
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->hotspotPW:Ljava/lang/String;

    .line 303
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "PREFS_HOTSPOT_PASSWORD"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    return-void

    .line 300
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "expected hotspotPW not to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setHotspotUserName(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 312
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->hotspotUserName:Ljava/lang/String;

    .line 313
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "PREFS_HOTSPOT_LOGIN_NAME"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    return-void

    .line 310
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "expected hotspotUserName not to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRefreshToken(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 322
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->refreshToken:Ljava/lang/String;

    .line 323
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    const-string v1, "refreshToken"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    .line 325
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SET RefreshToken: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 320
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter oAuthToken has to be non null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setSkotiRegisterTimestamp(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 372
    iput-wide p1, p0, Lde/telekom/epub/business/TokenManager;->skotiRegisterTimestamp:J

    .line 374
    iget-object v0, p0, Lde/telekom/epub/business/TokenManager;->encryptedProperties:Lde/telekom/epub/utils/EncryptedProperties;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "skotiRegisterTimestamp"

    invoke-virtual {v0, p2, p1}, Lde/telekom/epub/utils/EncryptedProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    invoke-virtual {p0}, Lde/telekom/epub/business/TokenManager;->persistData()V

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 355
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current userid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/TokenManager;->userId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    sget-object v0, Lde/telekom/epub/business/TokenManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new userid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string v0, "null"

    .line 357
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p1, ""

    .line 360
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/business/TokenManager;->persistUserId(Ljava/lang/String;)V

    return-void
.end method

.method public setjSessionId(Ljava/lang/String;)V
    .locals 0

    .line 368
    iput-object p1, p0, Lde/telekom/epub/business/TokenManager;->jSessionId:Ljava/lang/String;

    return-void
.end method
