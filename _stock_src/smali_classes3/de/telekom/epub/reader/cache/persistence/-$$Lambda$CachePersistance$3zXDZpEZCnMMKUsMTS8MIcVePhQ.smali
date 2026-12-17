.class public final synthetic Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/reader/model/Pagination;

.field public final synthetic f$1:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;->f$0:Lde/telekom/epub/reader/model/Pagination;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;->f$1:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;->f$0:Lde/telekom/epub/reader/model/Pagination;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;->f$1:Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->lambda$getCache$3(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;Ljava/util/List;)V

    return-void
.end method
