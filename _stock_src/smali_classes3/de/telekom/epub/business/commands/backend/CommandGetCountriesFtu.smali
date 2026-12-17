.class public Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;
.super Ljava/lang/Object;
.source "CommandGetCountriesFtu.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final listener:Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;

.field private final selectedLanguage:Ljava/util/Locale;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->selectedLanguage:Ljava/util/Locale;

    .line 63
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->listener:Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;

    return-void
.end method

.method private executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 5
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

    .line 113
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p2

    .line 114
    invoke-interface {p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 115
    invoke-virtual {p2, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    .line 116
    invoke-virtual {p2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lretrofit2/Response;

    .line 117
    invoke-virtual {p2}, Lretrofit2/Response;->code()I

    move-result v0

    .line 118
    invoke-static {p2}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p2

    .line 119
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    new-array v1, v2, [Ljava/lang/Object;

    .line 120
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const-string v3, "response status: %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p2, v1, v4

    const-string v3, "response: %s"

    .line 121
    invoke-static {v3, v1}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/16 v1, 0xc8

    if-eq v0, v1, :cond_3

    const/16 v1, 0xcc

    if-eq v0, v1, :cond_2

    const/16 v1, 0x194

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 130
    :cond_1
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    const/4 p2, 0x3

    invoke-direct {p1, v2, p2}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    throw p1

    .line 127
    :cond_2
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    invoke-direct {p1, v2, v2}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    throw p1

    .line 135
    :cond_3
    :goto_0
    invoke-static {v0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    return-object p2
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 75
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 77
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->selectedLanguage:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFirstTimeUsageCountriesUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 80
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v3, "countries"

    .line 81
    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v3, "languageCode"

    .line 82
    invoke-virtual {v2, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 83
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 90
    invoke-static {v1, v2, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    .line 91
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 95
    :try_start_0
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseFirstTimeUsageCountriesRebrandableFlag(Ljava/lang/String;)Z

    move-result v1

    .line 96
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsRebrandableDevice(Z)V

    .line 98
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseFirstTimeUsageCountries(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 100
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 103
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->listener:Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;->onRequestFinished(Ljava/util/List;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 154
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
