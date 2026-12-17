.class public final Lde/telekom/epub/business/rxnet/files/FileApiClient;
.super Lde/telekom/epub/business/rxnet/ApiClient;
.source "FileApiClient.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J8\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062&\u0010\u0007\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0008j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u0001`\tH\u0002J&\u0010\n\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\r0\u000c0\u000b2\u0006\u0010\u000e\u001a\u00020\u00062\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0006H\u0007J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0013\u001a\u00020\u0006H\u0002J8\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0005\u001a\u00020\u00062&\u0010\u0007\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0008j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u0001`\tH\u0007\u00a8\u0006\u0016"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/files/FileApiClient;",
        "Lde/telekom/epub/business/rxnet/ApiClient;",
        "()V",
        "buildBaseMultipartClient",
        "Lretrofit2/Retrofit;",
        "fullUrl",
        "",
        "headers",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "createFeedbackMultipartClient",
        "Lio/reactivex/rxjava3/core/Observable;",
        "Lretrofit2/Response;",
        "Lokhttp3/ResponseBody;",
        "feedbackInfo",
        "screenshotPath",
        "createFilePart",
        "Lokhttp3/MultipartBody$Part;",
        "partName",
        "filePath",
        "createMultipartGenericClient",
        "Lde/telekom/epub/business/rxnet/files/FileApiInterface;",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lde/telekom/epub/business/rxnet/files/FileApiClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/files/FileApiClient;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/files/FileApiClient;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/files/FileApiClient;->INSTANCE:Lde/telekom/epub/business/rxnet/files/FileApiClient;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/business/rxnet/ApiClient;-><init>()V

    return-void
.end method

.method private final buildBaseMultipartClient(Ljava/lang/String;Ljava/util/HashMap;)Lretrofit2/Retrofit;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lretrofit2/Retrofit;"
        }
    .end annotation

    .line 62
    invoke-static {p1}, Lde/telekom/epub/business/rxnet/ApiClient;->buildBaseUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 63
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createHeadersInterceptor(Ljava/util/HashMap;)Lokhttp3/Interceptor;

    move-result-object p2

    .line 64
    new-instance v0, Lretrofit2/Retrofit$Builder;

    invoke-direct {v0}, Lretrofit2/Retrofit$Builder;-><init>()V

    .line 65
    invoke-virtual {v0, p1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 66
    invoke-static {}, Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;->create()Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;

    move-result-object v0

    check-cast v0, Lretrofit2/CallAdapter$Factory;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 67
    invoke-static {p2, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createBasicHttpClient(Lokhttp3/Interceptor;Z)Lokhttp3/OkHttpClient;

    move-result-object p2

    invoke-virtual {p1, p2}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 68
    invoke-virtual {p1}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object p1

    const-string p2, "Builder()\n            .b\u2026se))\n            .build()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public static final createFeedbackMultipartClient(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "feedbackInfo"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFeedbackGeneralURL()Ljava/lang/String;

    move-result-object v0

    .line 27
    invoke-static {}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListForFeedbackRequest()Ljava/util/HashMap;

    move-result-object v1

    .line 29
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 30
    move-object v3, v2

    check-cast v3, Ljava/util/Map;

    const-string v4, "application/json; charset=UTF-8"

    .line 31
    invoke-static {v4}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v4

    .line 30
    invoke-static {v4, p0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p0

    const-string v4, "create(\n            Medi\u2026   feedbackInfo\n        )"

    invoke-static {p0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "feedback"

    invoke-interface {v3, v4, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 37
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    sget-object v3, Lde/telekom/epub/business/rxnet/files/FileApiClient;->INSTANCE:Lde/telekom/epub/business/rxnet/files/FileApiClient;

    const-string v4, "screenshot"

    invoke-direct {v3, v4, p1}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createFilePart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Part;

    move-result-object p1

    .line 38
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string p1, "feedbackUrl"

    .line 45
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createMultipartGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    move-result-object p1

    .line 46
    check-cast p0, Ljava/util/List;

    invoke-interface {p1, v0, v2, p0}, Lde/telekom/epub/business/rxnet/files/FileApiInterface;->postMultipartData(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private final createFilePart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Part;
    .locals 1

    .line 72
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->getMediaType(Ljava/io/File;)Lokhttp3/MediaType;

    move-result-object p2

    .line 74
    invoke-static {p2, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;

    move-result-object p2

    .line 75
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Lokhttp3/MultipartBody$Part;->createFormData(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Part;

    move-result-object p1

    const-string p2, "createFormData(partName, file.name, requestFile)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public static final createMultipartGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/files/FileApiInterface;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lde/telekom/epub/business/rxnet/files/FileApiInterface;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fullUrl"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    sget-object v0, Lde/telekom/epub/business/rxnet/files/FileApiClient;->INSTANCE:Lde/telekom/epub/business/rxnet/files/FileApiClient;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->buildBaseMultipartClient(Ljava/lang/String;Ljava/util/HashMap;)Lretrofit2/Retrofit;

    move-result-object p0

    const-class p1, Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    .line 55
    invoke-virtual {p0, p1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "buildBaseMultipartClient\u2026ApiInterface::class.java)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    return-object p0
.end method
