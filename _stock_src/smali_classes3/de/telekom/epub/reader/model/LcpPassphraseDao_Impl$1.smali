.class Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "LcpPassphraseDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lde/telekom/epub/reader/model/LcpPassphrase;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$1;->this$0:Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/LcpPassphrase;)V
    .locals 3

    .line 37
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/LcpPassphrase;->getDate()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 38
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/LcpPassphrase;->getHashesPassphrase()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 39
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/LcpPassphrase;->getHashesPassphrase()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 29
    check-cast p2, Lde/telekom/epub/reader/model/LcpPassphrase;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/LcpPassphrase;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "INSERT OR ABORT INTO `LcpPassphrase` (`CREATION_DATE`,`HASH`) VALUES (?,?)"

    return-object v0
.end method
