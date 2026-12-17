.class Lde/telekom/epub/tracking/MetricDataDao_Impl$8;
.super Ljava/lang/Object;
.source "MetricDataDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/tracking/MetricDataDao_Impl;->clearTableRange(JJ)Lio/reactivex/rxjava3/core/Maybe;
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

.field final synthetic val$firstMetricId:J

.field final synthetic val$lastMetricId:J


# direct methods
.method constructor <init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;JJ)V
    .locals 0

    .line 155
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    iput-wide p2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->val$firstMetricId:J

    iput-wide p4, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->val$lastMetricId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Integer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$300(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 160
    iget-wide v1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->val$firstMetricId:J

    const/4 v3, 0x1

    invoke-interface {v0, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 162
    iget-wide v1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->val$lastMetricId:J

    const/4 v3, 0x2

    invoke-interface {v0, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 163
    iget-object v1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 165
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 166
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 170
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$300(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-object v1

    :catchall_0
    move-exception v1

    .line 169
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 170
    iget-object v2, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/tracking/MetricDataDao_Impl;->access$300(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 171
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;->call()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
