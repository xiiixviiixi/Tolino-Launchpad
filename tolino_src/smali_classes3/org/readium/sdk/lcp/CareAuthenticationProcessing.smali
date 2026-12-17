.class public Lorg/readium/sdk/lcp/CareAuthenticationProcessing;
.super Ljava/lang/Object;
.source "CareAuthenticationProcessing.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mAuthenticationUrl:Ljava/lang/String;

.field private mBookPath:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mCredentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

.field private mDeviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

.field private mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

.field private mErrorMessage:Ljava/lang/String;

.field private mIsError:Z

.field private mLcpService:Lorg/readium/sdk/lcp/Service;

.field private mLicense:Lorg/readium/sdk/lcp/License;

.field private mShouldRetry:Z

.field private mUserkey:Ljava/lang/String;

.field private final pref_string:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;Lorg/readium/sdk/lcp/CredentialHandler;Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "CareAuthProcessing"

    .line 29
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLcpService:Lorg/readium/sdk/lcp/Service;

    .line 33
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mBookPath:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    .line 35
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDeviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    .line 36
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mCredentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 37
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

    .line 38
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mUserkey:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mAuthenticationUrl:Ljava/lang/String;

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mIsError:Z

    .line 41
    new-instance v1, Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mErrorMessage:Ljava/lang/String;

    .line 42
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mShouldRetry:Z

    const-string v0, "CareAuthenticationTokens"

    .line 44
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->pref_string:Ljava/lang/String;

    .line 53
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mContext:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLcpService:Lorg/readium/sdk/lcp/Service;

    .line 55
    iput-object p3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mBookPath:Ljava/lang/String;

    .line 56
    iput-object p4, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    .line 57
    iput-object p5, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDeviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    .line 58
    iput-object p6, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mCredentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 59
    iput-object p7, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

    return-void
.end method

.method static synthetic access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mIsError:Z

    return p1
.end method

.method static synthetic access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mErrorMessage:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mShouldRetry:Z

    return p1
.end method

.method static synthetic access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;
    .locals 0

    .line 28
    iget-object p0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

    return-object p0
.end method

.method static synthetic access$500(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->storeToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$600(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/License;
    .locals 0

    .line 28
    iget-object p0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    return-object p0
.end method

.method static synthetic access$700(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->newResourceRequest(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$802(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mUserkey:Ljava/lang/String;

    return-object p1
.end method

.method private getToken(Ljava/lang/String;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;
    .locals 7

    .line 94
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mContext:Landroid/content/Context;

    const-string v1, "CareAuthenticationTokens"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 96
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 97
    new-instance v3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;

    invoke-direct {v3, p0, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;-><init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;)V

    const-string v4, "access_token"

    .line 98
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->access_token:Ljava/lang/String;

    const-string v4, "refresh_token"

    .line 99
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->refresh_token:Ljava/lang/String;

    .line 101
    new-instance v4, Ljava/util/Date;

    const-string v5, "expiration_date"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    iput-object v4, v3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->expiration_date:Ljava/util/Date;

    .line 104
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 105
    iget-object v4, v3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->expiration_date:Ljava/util/Date;

    invoke-virtual {v2, v4}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 107
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :cond_0
    return-object v3

    :catch_0
    move-exception p1

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONException while trying to get token: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CareAuthProcessing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private newResourceRequest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bearer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resource request URL before device_id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CareAuthProcessing"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "{?device_id}"

    const-string v2, ""

    .line 228
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 229
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDeviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    .line 230
    invoke-interface {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    const-string v2, "device_id"

    invoke-virtual {p1, v2, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resource request URL after device_id added: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v0

    const-string v1, "GET"

    .line 236
    invoke-interface {v0, v1, p1}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v0, "Readium Ion"

    const/4 v1, 0x2

    .line 237
    invoke-interface {p1, v0, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v0, 0x1770

    .line 240
    invoke-interface {p1, v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v0, "Authorization"

    .line 249
    invoke-interface {p1, v0, p2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 251
    invoke-interface {p1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object p1

    .line 252
    invoke-interface {p1}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object p1

    new-instance p2, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;

    invoke-direct {p2, p0}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;-><init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)V

    .line 255
    invoke-interface {p1, p2}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method private newTokenRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "grant_type=password&username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&password="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&scope=lcp:keys:read"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 122
    iget-object p3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mContext:Landroid/content/Context;

    invoke-static {p3}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object p3

    const-string v0, "POST"

    .line 123
    invoke-interface {p3, v0, p1}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v0, "Readium Ion"

    const/4 v1, 0x2

    .line 124
    invoke-interface {p3, v0, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p3

    check-cast p3, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v0, 0x1770

    .line 127
    invoke-interface {p3, v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p3

    check-cast p3, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v0, "Content-Type"

    const-string v1, "application/x-www-form-urlencoded"

    .line 136
    invoke-interface {p3, v0, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p3

    check-cast p3, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 137
    invoke-interface {p3, p2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setStringBody(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/koushikdutta/ion/builder/Builders$Any$F;

    .line 139
    invoke-interface {p2}, Lcom/koushikdutta/ion/builder/Builders$Any$F;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object p2

    .line 140
    invoke-interface {p2}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object p2

    new-instance p3, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;

    invoke-direct {p3, p0, p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;-><init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)V

    .line 143
    invoke-interface {p2, p3}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method private storeToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 75
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 76
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 v1, 0xd

    .line 77
    invoke-virtual {v0, v1, p4}, Ljava/util/Calendar;->add(II)V

    .line 78
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p4

    .line 79
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "access_token"

    .line 82
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "refresh_token"

    .line 83
    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "expiration_date"

    .line 84
    invoke-virtual {p4}, Ljava/util/Date;->getTime()J

    move-result-wide p3

    invoke-virtual {v0, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 85
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mContext:Landroid/content/Context;

    const-string p3, "CareAuthenticationTokens"

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 86
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "JSONException while trying to store token: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CareAuthProcessing"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public continueWithCredentials(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 358
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mAuthenticationUrl:Ljava/lang/String;

    invoke-direct {p0, v0, p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->newTokenRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getErrorMessage()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getShouldRetry()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mShouldRetry:Z

    return v0
.end method

.method public getUserKey()Ljava/lang/String;
    .locals 1

    .line 362
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mUserkey:Ljava/lang/String;

    return-object v0
.end method

.method public isError()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mIsError:Z

    return v0
.end method

.method public start()V
    .locals 5

    const-string v0, "CareAuthProcessing"

    const-string v1, "start()"

    .line 319
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v1}, Lorg/readium/sdk/lcp/License;->getLink_Authentication()Ljava/lang/String;

    move-result-object v1

    .line 322
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Authentication link: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const-string v1, "no authentication link in license"

    .line 325
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iput-boolean v3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mIsError:Z

    const-string v0, "No authentication link in license"

    .line 327
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mErrorMessage:Ljava/lang/String;

    .line 328
    iput-boolean v3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mShouldRetry:Z

    .line 329
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {v0, v3}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 333
    :cond_0
    iput-object v1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mAuthenticationUrl:Ljava/lang/String;

    .line 335
    invoke-direct {p0, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->getToken(Ljava/lang/String;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 337
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Token got from preferences: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->access_token:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " expiration date = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->expiration_date:Ljava/util/Date;

    invoke-virtual {v4}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iget-object v2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v2}, Lorg/readium/sdk/lcp/License;->getLink_Resource()Ljava/lang/String;

    move-result-object v2

    .line 340
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    const-string v1, "no resource link in license"

    .line 341
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iput-boolean v3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mIsError:Z

    const-string v0, "No resource link in license"

    .line 343
    iput-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mErrorMessage:Ljava/lang/String;

    .line 344
    iput-boolean v3, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mShouldRetry:Z

    .line 345
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mDoneCallback:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {v0, v3}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 349
    :cond_1
    iget-object v0, v1, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->access_token:Ljava/lang/String;

    invoke-direct {p0, v2, v0}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->newResourceRequest(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    :cond_2
    iget-object v0, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mCredentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    if-eqz v0, :cond_3

    .line 353
    iget-object v1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    invoke-interface {v0, v1}, Lorg/readium/sdk/lcp/CredentialHandler;->decrypt(Lorg/readium/sdk/lcp/License;)V

    :cond_3
    return-void
.end method
