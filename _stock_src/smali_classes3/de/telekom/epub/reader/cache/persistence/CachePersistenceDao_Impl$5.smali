.class Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;
.super Ljava/lang/Object;
.source "CachePersistenceDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->insertOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

.field final synthetic val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Long;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 206
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$100(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/EntityInsertionAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->val$model:Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-virtual {v0, v1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnId(Ljava/lang/Object;)J

    move-result-wide v0

    .line 207
    iget-object v2, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 208
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 210
    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 211
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-virtual {p0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;->call()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
