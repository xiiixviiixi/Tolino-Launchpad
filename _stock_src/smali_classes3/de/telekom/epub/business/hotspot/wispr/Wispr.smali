.class public Lde/telekom/epub/business/hotspot/wispr/Wispr;
.super Ljava/lang/Object;
.source "Wispr.java"

# interfaces
.implements Lde/telekom/epub/business/hotspot/wispr/IWispr;


# static fields
.field private static final AUTH_PARAMS_COUNT:I = 0x8

.field private static final LOG_TAG:Ljava/lang/String; = "Wispr"


# instance fields
.field private mCheckUrl:Ljava/lang/String;

.field private mHttpHandler:Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;

.field private mLogoffUrl:Ljava/lang/String;

.field private mRedirectResponse:Ljava/lang/String;

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getCheckUrlResponse(Z)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 67
    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mUserAgent:Ljava/lang/String;

    const-string v2, "http.useragent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Handling Redirect:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Wispr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "http.protocol.handle-redirects"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mHttpHandler:Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;

    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mCheckUrl:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;->executeGet(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sendAuthenticationRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lde/telekom/epub/business/hotspot/wispr/WisprException;
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 216
    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mUserAgent:Ljava/lang/String;

    const-string v2, "http.useragent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    new-instance v1, Ljava/util/HashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    const-string v2, "UserName"

    .line 219
    invoke-virtual {v1, v2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "Password"

    .line 220
    invoke-virtual {v1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "button"

    const-string p3, "Login"

    .line 221
    invoke-virtual {v1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "FNAME"

    const-string p3, "0"

    .line 222
    invoke-virtual {v1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "f_login_submit"

    const-string p3, "Senden"

    .line 223
    invoke-virtual {v1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mCheckUrl:Ljava/lang/String;

    const-string p3, "OriginatingServer"

    invoke-virtual {v1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    :try_start_0
    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mHttpHandler:Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;

    invoke-interface {p2, p1, v1, v0}, Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;->executePost(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 230
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    .line 232
    :goto_0
    invoke-static {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprUtils;->extractWisprXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sendLogoffRequest(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lde/telekom/epub/business/hotspot/wispr/WisprException;
        }
    .end annotation

    .line 248
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 249
    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mUserAgent:Ljava/lang/String;

    const-string v2, "http.useragent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mHttpHandler:Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;

    invoke-interface {v1, p1, v0}, Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;->executeGet(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 252
    invoke-static {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprUtils;->extractWisprXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private shouldHandleRedirection(Landroid/content/Context;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getLoginStatus(Ljava/lang/String;Landroid/content/Context;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    .locals 1

    .line 77
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginRequired:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 80
    :try_start_0
    invoke-direct {p0, p2}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->shouldHandleRedirection(Landroid/content/Context;)Z

    move-result p2

    .line 81
    invoke-direct {p0, p2}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->getCheckUrlResponse(Z)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mRedirectResponse:Ljava/lang/String;

    .line 82
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 83
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 86
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not reach the check URL."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Wispr"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->TechnicalError:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    :cond_0
    :goto_0
    return-object v0
.end method

.method public getLoginUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    const-string v1, "Wispr"

    const/4 v2, 0x0

    .line 98
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mRedirectResponse:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 100
    invoke-direct {p0, p1}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->shouldHandleRedirection(Landroid/content/Context;)Z

    move-result p1

    .line 101
    invoke-direct {p0, p1}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->getCheckUrlResponse(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mRedirectResponse:Ljava/lang/String;

    .line 103
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mRedirectResponse:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprUtils;->extractWisprXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "Found XML: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    .line 104
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    new-instance v3, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;

    invoke-direct {v3}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;-><init>()V

    .line 107
    invoke-virtual {v3, p1}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->parse(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->getResponseCode()I

    move-result p1

    sget-object v4, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->NoError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {v4}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result v4

    if-ne p1, v4, :cond_1

    .line 110
    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->getLoginURL()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lde/telekom/epub/business/hotspot/wispr/WisprException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, p1

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v3, "Invalid WISPr document in login redirect."

    .line 119
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception p1

    const-string v3, "Failed to extract WISPr document from login redirect."

    .line 116
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_2
    move-exception p1

    const-string v3, "Failed to retrieve check URL during login."

    .line 113
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-object v2
.end method

.method public getLogoffUrl()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mLogoffUrl:Ljava/lang/String;

    return-object v0
.end method

.method public login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    .locals 4

    const-string v0, ""

    const-string v1, "Wispr"

    .line 137
    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->TechnicalError:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 139
    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->sendAuthenticationRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Found XML: %s"

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, p3, v3

    .line 140
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    new-instance p2, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;

    invoke-direct {p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;-><init>()V

    .line 143
    invoke-virtual {p2, p1}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->parse(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getResponseCode()I

    move-result p1

    .line 147
    sget-object p3, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {p3}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result p3

    if-ne p1, p3, :cond_0

    .line 148
    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getLogoffURL()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mLogoffUrl:Ljava/lang/String;

    .line 149
    sget-object p1, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    :goto_0
    move-object v2, p1

    goto :goto_1

    .line 150
    :cond_0
    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result p2

    if-ne p1, p2, :cond_1

    .line 151
    sget-object p1, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lde/telekom/epub/business/hotspot/wispr/WisprException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "Invalid WISPr document in authentication response."

    .line 160
    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catch_1
    move-exception p1

    const-string p2, "Failed to extract WISPr document from authentication response."

    .line 157
    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catch_2
    move-exception p1

    const-string p2, "Failed to send authentication request."

    .line 154
    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-object v2
.end method

.method public logoff(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    .locals 6

    const-string v0, ""

    const-string v1, "Wispr"

    .line 171
    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->TechnicalError:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 173
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->sendLogoffRequest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "Found XML: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    .line 174
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    new-instance v3, Lde/telekom/epub/business/hotspot/wispr/LogoffResponseParser;

    invoke-direct {v3}, Lde/telekom/epub/business/hotspot/wispr/LogoffResponseParser;-><init>()V

    .line 177
    invoke-virtual {v3, p1}, Lde/telekom/epub/business/hotspot/wispr/LogoffResponseParser;->parse(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/LogoffResponseParser;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/LogoffResponseParser;->getResponseCode()I

    move-result p1

    sget-object v3, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LogoffSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {v3}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result v3

    if-ne p1, v3, :cond_0

    .line 181
    sget-object p1, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LogoutSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lde/telekom/epub/business/hotspot/wispr/WisprException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, p1

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v3, "Invalid WISPr document in logoff response."

    .line 190
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception p1

    const-string v3, "Failed to extract WISPr document from logoff response."

    .line 187
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/wispr/WisprException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_2
    move-exception p1

    const-string v3, "Failed to send logoff request."

    .line 184
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-object v2
.end method

.method public setHttpParams(Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mHttpHandler:Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;

    .line 260
    iput-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mUserAgent:Ljava/lang/String;

    .line 261
    iput-object p3, p0, Lde/telekom/epub/business/hotspot/wispr/Wispr;->mCheckUrl:Ljava/lang/String;

    return-void
.end method
