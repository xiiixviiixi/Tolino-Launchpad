.class Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;
.super Ljava/lang/Object;
.source "ReadingTimeDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->insertAll([Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)Lio/reactivex/rxjava3/core/Maybe;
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

.field final synthetic val$readingTimes:[Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;[Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->val$readingTimes:[Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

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

    .line 88
    invoke-virtual {p0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->call()Ljava/util/List;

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

    .line 91
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 93
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$100(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/EntityInsertionAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->val$readingTimes:[Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

    invoke-virtual {v0, v1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnIdsList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 94
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 98
    throw v0
.end method
