.class Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$3;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "ViewingConfigDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lde/telekom/epub/reader/model/ViewingConfig;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$3;->this$0:Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 2

    .line 110
    iget p2, p2, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    int-to-long v0, p2

    const/4 p2, 0x1

    invoke-interface {p1, p2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 102
    check-cast p2, Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$3;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "DELETE FROM `ViewingConfig` WHERE `id` = ?"

    return-object v0
.end method
