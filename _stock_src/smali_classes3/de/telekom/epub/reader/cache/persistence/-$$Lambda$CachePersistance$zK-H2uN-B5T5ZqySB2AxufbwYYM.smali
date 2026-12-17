.class public final synthetic Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$zK-H2uN-B5T5ZqySB2AxufbwYYM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/reader/cache/persistence/CachePersistance;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$zK-H2uN-B5T5ZqySB2AxufbwYYM;->f$0:Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$zK-H2uN-B5T5ZqySB2AxufbwYYM;->f$0:Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->lambda$deleteDeprecatedCacheFlow$4$CachePersistance(Ljava/lang/Integer;)V

    return-void
.end method
