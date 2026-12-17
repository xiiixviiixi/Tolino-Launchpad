.class Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;
.super Ljava/lang/Object;
.source "SkotiChapterDataDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->deleteAllChaptersForSkotiBook(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Maybe;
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
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

.field final synthetic val$stableBookId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->val$stableBookId:Ljava/lang/String;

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

    .line 130
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$300(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->val$stableBookId:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 133
    invoke-interface {v0, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 135
    :cond_0
    invoke-interface {v0, v2, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 137
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 139
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 140
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 144
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$300(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-object v1

    :catchall_0
    move-exception v1

    .line 143
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 144
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$300(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 145
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;->call()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
