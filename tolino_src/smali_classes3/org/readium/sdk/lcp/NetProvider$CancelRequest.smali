.class Lorg/readium/sdk/lcp/NetProvider$CancelRequest;
.super Landroid/os/AsyncTask;
.source "NetProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/lcp/NetProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CancelRequest"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Long;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/lcp/NetProvider;


# direct methods
.method private constructor <init>(Lorg/readium/sdk/lcp/NetProvider;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;->this$0:Lorg/readium/sdk/lcp/NetProvider;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/NetProvider$1;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;-><init>(Lorg/readium/sdk/lcp/NetProvider;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 66
    check-cast p1, [Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;->doInBackground([Ljava/lang/Long;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Long;)Ljava/lang/Void;
    .locals 4

    .line 69
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 70
    iget-object v3, p0, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;->this$0:Lorg/readium/sdk/lcp/NetProvider;

    invoke-static {v3}, Lorg/readium/sdk/lcp/NetProvider;->access$000(Lorg/readium/sdk/lcp/NetProvider;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/koushikdutta/async/future/Future;

    .line 71
    invoke-interface {v2}, Lcom/koushikdutta/async/future/Future;->cancel()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
