.class public final synthetic Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$iI7edVO6TQmRwaUhiwvv6CIwb4A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$iI7edVO6TQmRwaUhiwvv6CIwb4A;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/rxnet/-$$Lambda$ApiClient$iI7edVO6TQmRwaUhiwvv6CIwb4A;->f$0:Ljava/lang/String;

    check-cast p1, Lretrofit2/Response;

    invoke-static {v0, p1}, Lde/telekom/epub/business/rxnet/ApiClient;->lambda$createSkotiDeviceRegisterClient$1(Ljava/lang/String;Lretrofit2/Response;)V

    return-void
.end method
