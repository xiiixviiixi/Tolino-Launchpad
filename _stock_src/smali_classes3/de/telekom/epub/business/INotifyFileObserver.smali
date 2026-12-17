.class public final Lde/telekom/epub/business/INotifyFileObserver;
.super Ljava/lang/Object;
.source "Inotify.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInotify.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Inotify.kt\nde/telekom/epub/business/INotifyFileObserver\n+ 2 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,246:1\n477#2,7:247\n*S KotlinDebug\n*F\n+ 1 Inotify.kt\nde/telekom/epub/business/INotifyFileObserver\n*L\n206#1:247,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B+\u0012$\u0010\u0002\u001a \u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0003\u00a2\u0006\u0002\u0010\u0007J\u0016\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0004J\u000e\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u0004J\u000e\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u000f\u001a\u00020\u0005J\u0006\u0010\u0013\u001a\u00020\u0006J\u0006\u0010\u0014\u001a\u00020\u0006R,\u0010\u0002\u001a \u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lde/telekom/epub/business/INotifyFileObserver;",
        "",
        "callback",
        "Lkotlin/Function4;",
        "",
        "",
        "",
        "(Lkotlin/jvm/functions/Function4;)V",
        "inotify",
        "Lde/telekom/epub/business/Inotify;",
        "pathMap",
        "",
        "thread",
        "Ljava/lang/Thread;",
        "addWatch",
        "path",
        "mask",
        "rmWatch",
        "wd",
        "startWatching",
        "stopWatching",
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


# instance fields
.field private final callback:Lkotlin/jvm/functions/Function4;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function4<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final inotify:Lde/telekom/epub/business/Inotify;

.field private final pathMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function4;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function4<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    iput-object p1, p0, Lde/telekom/epub/business/INotifyFileObserver;->callback:Lkotlin/jvm/functions/Function4;

    .line 171
    new-instance p1, Lde/telekom/epub/business/Inotify;

    invoke-direct {p1}, Lde/telekom/epub/business/Inotify;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/INotifyFileObserver;->inotify:Lde/telekom/epub/business/Inotify;

    .line 172
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lde/telekom/epub/business/INotifyFileObserver;->pathMap:Ljava/util/Map;

    return-void
.end method

.method public static synthetic lambda$RgAcSXmMJhSa0tminqK9NFTsqVQ(Lde/telekom/epub/business/INotifyFileObserver;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/INotifyFileObserver;->startWatching$lambda-1(Lde/telekom/epub/business/INotifyFileObserver;)V

    return-void
.end method

.method private static final startWatching$lambda-1(Lde/telekom/epub/business/INotifyFileObserver;)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->inotify:Lde/telekom/epub/business/Inotify;

    invoke-virtual {v0}, Lde/telekom/epub/business/Inotify;->poll()Ljava/util/List;

    move-result-object v0

    .line 221
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/Event;

    .line 222
    iget-object v2, p0, Lde/telekom/epub/business/INotifyFileObserver;->pathMap:Ljava/util/Map;

    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getWd()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/String;

    .line 223
    iget-object v3, p0, Lde/telekom/epub/business/INotifyFileObserver;->callback:Lkotlin/jvm/functions/Function4;

    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getWd()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getMask()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v4, v2, v5, v6}, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getMask()I

    move-result v2

    const v3, 0x8000

    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 226
    iget-object v2, p0, Lde/telekom/epub/business/INotifyFileObserver;->pathMap:Ljava/util/Map;

    invoke-virtual {v1}, Lde/telekom/epub/business/Event;->getWd()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method


# virtual methods
.method public final addWatch(Ljava/lang/String;I)I
    .locals 2

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->inotify:Lde/telekom/epub/business/Inotify;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/business/Inotify;->addWatch(Ljava/lang/String;I)I

    move-result p2

    .line 186
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->pathMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return p2
.end method

.method public final rmWatch(I)V
    .locals 1

    .line 196
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->inotify:Lde/telekom/epub/business/Inotify;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/Inotify;->rmWatch(I)V

    return-void
.end method

.method public final rmWatch(Ljava/lang/String;)V
    .locals 4

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->pathMap:Ljava/util/Map;

    .line 247
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 248
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 249
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 206
    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 250
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 253
    :cond_1
    check-cast v1, Ljava/util/Map;

    .line 206
    invoke-static {v1}, Lkotlin/collections/MapsKt;->toList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    .line 207
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Pair;

    if-eqz p1, :cond_2

    .line 210
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/INotifyFileObserver;->rmWatch(I)V

    :cond_2
    return-void
.end method

.method public final startWatching()V
    .locals 2

    .line 218
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/business/-$$Lambda$INotifyFileObserver$RgAcSXmMJhSa0tminqK9NFTsqVQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/-$$Lambda$INotifyFileObserver$RgAcSXmMJhSa0tminqK9NFTsqVQ;-><init>(Lde/telekom/epub/business/INotifyFileObserver;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 232
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 233
    iput-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->thread:Ljava/lang/Thread;

    return-void
.end method

.method public final stopWatching()V
    .locals 1

    .line 241
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->thread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 242
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->thread:Ljava/lang/Thread;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    :goto_1
    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lde/telekom/epub/business/INotifyFileObserver;->thread:Ljava/lang/Thread;

    return-void
.end method
