.class Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$2;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "CachePersistenceDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$2;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V
    .locals 3

    .line 116
    iget-wide v0, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->bookId:J

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 117
    iget p2, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pageId:I

    int-to-long v0, p2

    const/4 p2, 0x2

    invoke-interface {p1, p2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 108
    check-cast p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$2;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "DELETE FROM `readerPersistenceCache` WHERE `bookId` = ? AND `pageNumber` = ?"

    return-object v0
.end method
