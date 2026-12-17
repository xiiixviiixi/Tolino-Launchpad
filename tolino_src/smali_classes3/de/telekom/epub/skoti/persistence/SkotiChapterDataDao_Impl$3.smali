.class Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$3;
.super Landroidx/room/SharedSQLiteStatement;
.source "SkotiChapterDataDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$3;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "DELETE FROM SkotiChapterData WHERE STABLE_BOOK_ID = (?)"

    return-object v0
.end method
