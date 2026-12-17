.class Lde/telekom/epub/tracking/MetricDataDao_Impl$9;
.super Ljava/lang/Object;
.source "MetricDataDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/tracking/MetricDataDao_Impl;->clearTable()Lio/reactivex/rxjava3/core/Maybe;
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
.field final synthetic this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Integer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$400(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 182
    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 184
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 185
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 189
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$400(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-object v1

    :catchall_0
    move-exception v1

    .line 188
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 189
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$400(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 190
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;->call()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
