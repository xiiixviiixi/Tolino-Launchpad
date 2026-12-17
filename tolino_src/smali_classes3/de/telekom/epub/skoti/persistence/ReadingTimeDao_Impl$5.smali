.class Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;
.super Ljava/lang/Object;
.source "ReadingTimeDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->insertList(Ljava/util/List;)Lio/reactivex/rxjava3/core/Maybe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Ljava/lang/Long;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

.field final synthetic val$readingTimes:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Ljava/util/List;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->val$readingTimes:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 110
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$100(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/EntityInsertionAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->val$readingTimes:Ljava/util/List;

    invoke-virtual {v0, v1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnIdsList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    .line 111
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 115
    throw v0
.end method
