.class public Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;
.super Ljava/lang/Object;
.source "CommandGetResellersFtu.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final listener:Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;

.field private final selectedCountryOption:Lde/telekom/epub/business/beans/BeanCountryFtu;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanCountryFtu;Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->listener:Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;

    .line 49
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->selectedCountryOption:Lde/telekom/epub/business/beans/BeanCountryFtu;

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

    .line 111
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p2

    .line 112
    invoke-interface {p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 113
    invoke-virtual {p2, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    .line 114
    invoke-virtual {p2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lretrofit2/Response;

    .line 115
    invoke-virtual {p2}, Lretrofit2/Response;->code()I

    move-result v0

    .line 116
    invoke-static {p2}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 117
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "response status: %s"

    invoke-static {v3, v2}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v2, v1, [Ljava/lang/Object;

    aput-object p2, v2, v4

    const-string v3, "response: %s"

    .line 118
    invoke-static {v3, v2}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_2

    const/16 v2, 0xcc

    const/4 v3, 0x2

    if-eq v0, v2, :cond_1

    const/16 v1, 0x194

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    const/4 p2, 0x3

    invoke-direct {p1, v3, p2}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    throw p1

    .line 124
    :cond_1
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    invoke-direct {p1, v3, v1}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    throw p1

    .line 132
    :cond_2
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
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 65
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 70
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 71
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 72
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->selectedCountryOption:Lde/telekom/epub/business/beans/BeanCountryFtu;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCountryFtu;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    .line 74
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFirstTimeUsageResellersUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 75
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "resellers"

    .line 76
    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 77
    invoke-static {}, Lde/telekom/epub/application/Globals;->getClientTypeOSName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "client_type"

    invoke-virtual {v3, v5, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "countryCode"

    .line 78
    invoke-virtual {v3, v4, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v3, "languageCode"

    .line 79
    invoke-virtual {v2, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 80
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
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 95
    :try_start_0
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseFirstTimeUsageResellers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 97
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 100
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->listener:Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;->onRequestFinished(Ljava/util/List;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 167
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
