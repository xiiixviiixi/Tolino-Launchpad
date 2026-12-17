.class public Lde/telekom/epub/business/rxnet/family/FamilyApiClient;
.super Lde/telekom/epub/business/rxnet/ApiClient;
.source "FamilyApiClient.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/business/rxnet/ApiClient;-><init>()V

    return-void
.end method

.method private static buildFamilyNewMemberHeaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bearer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Authorization"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "Accept"

    const-string v1, "application/json; charset=UTF-8"

    .line 39
    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object p0

    const-string v2, "Hardware-Id"

    invoke-virtual {v0, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "Content-Type"

    .line 41
    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "Reseller-Id"

    .line 42
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;
    .locals 2

    .line 57
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFamilyUrl()Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->buildGenericV2Headers()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createFamilyClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object v0

    return-object v0
.end method

.method private static createFamilyClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;"
        }
    .end annotation

    .line 21
    invoke-static {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->buildBaseUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 22
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    .line 23
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->setLenient()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 24
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    .line 25
    invoke-static {p1}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createHeadersInterceptor(Ljava/util/HashMap;)Lokhttp3/Interceptor;

    move-result-object p1

    .line 27
    new-instance v1, Lretrofit2/Retrofit$Builder;

    invoke-direct {v1}, Lretrofit2/Retrofit$Builder;-><init>()V

    .line 28
    invoke-virtual {v1, p0}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 29
    invoke-static {v0}, Lretrofit2/converter/gson/GsonConverterFactory;->create(Lcom/google/gson/Gson;)Lretrofit2/converter/gson/GsonConverterFactory;

    move-result-object v0

    invoke-virtual {p0, v0}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 30
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-static {v0}, Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;->createWithScheduler(Lio/reactivex/rxjava3/core/Scheduler;)Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;

    move-result-object v0

    invoke-virtual {p0, v0}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 31
    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createBasicHttpClient(Lokhttp3/Interceptor;Z)Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-virtual {p0, p1}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object p0

    const-class p1, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    .line 33
    invoke-virtual {p0, p1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    return-object p0
.end method

.method public static createForNewMember(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;
    .locals 1

    .line 52
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFamilyUrl()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-static {p0, p1}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->buildFamilyNewMemberHeaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p0

    invoke-static {v0, p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createFamilyClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    return-object p0
.end method

.method public static createForResellerlist()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;
    .locals 2

    .line 47
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFamilyUrlResellerList()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->buildGenericV1Headers()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createFamilyClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object v0

    return-object v0
.end method
