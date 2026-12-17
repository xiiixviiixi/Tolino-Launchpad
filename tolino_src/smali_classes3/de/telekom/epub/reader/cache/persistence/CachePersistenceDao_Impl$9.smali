.class Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;
.super Ljava/lang/Object;
.source "CachePersistenceDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->updateOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

.field final synthetic val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Integer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 275
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 277
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$300(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/EntityDeletionOrUpdateAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-virtual {v0, v1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    .line 278
    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 279
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 282
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 271
    invoke-virtual {p0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;->call()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
