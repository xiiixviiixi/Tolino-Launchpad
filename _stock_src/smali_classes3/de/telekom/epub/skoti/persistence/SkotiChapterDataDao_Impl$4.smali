.class Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;
.super Ljava/lang/Object;
.source "SkotiChapterDataDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->insert(Lde/telekom/epub/skoti/persistence/SkotiChapterData;)Lio/reactivex/rxjava3/core/Maybe;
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
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

.field final synthetic val$skotiChapterData:Lde/telekom/epub/skoti/persistence/SkotiChapterData;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Lde/telekom/epub/skoti/persistence/SkotiChapterData;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    iput-object p2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->val$skotiChapterData:Lde/telekom/epub/skoti/persistence/SkotiChapterData;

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

    .line 77
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 79
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$100(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/EntityInsertionAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->val$skotiChapterData:Lde/telekom/epub/skoti/persistence/SkotiChapterData;

    invoke-virtual {v0, v1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnId(Ljava/lang/Object;)J

    move-result-wide v0

    .line 80
    iget-object v2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 81
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-static {v1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 84
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;->call()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
