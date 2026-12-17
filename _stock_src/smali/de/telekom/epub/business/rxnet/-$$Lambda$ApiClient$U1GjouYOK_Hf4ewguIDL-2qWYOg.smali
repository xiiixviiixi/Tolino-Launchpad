.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$U1GjouYOK_Hf4ewguIDL-2qWYOg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lokhttp3/Interceptor;


# instance fields
.field public final synthetic f$0:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(Ljava/util/HashMap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$U1GjouYOK_Hf4ewguIDL-2qWYOg;->f$0:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$U1GjouYOK_Hf4ewguIDL-2qWYOg;->f$0:Ljava/util/HashMap;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/ApiClient;->lambda$createHeadersInterceptor$0(Ljava/util/HashMap;Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method
