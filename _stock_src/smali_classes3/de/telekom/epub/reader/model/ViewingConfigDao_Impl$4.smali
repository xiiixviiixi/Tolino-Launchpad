.class Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$4;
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

    .line 113
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$4;->this$0:Lde/telekom/epub/reader/model/ViewingConfigDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 4

    .line 121
    iget v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    int-to-long v0, v0

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 122
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 123
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 125
    :cond_0
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 127
    :goto_0
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    const/4 v1, 0x3

    if-nez v0, :cond_1

    .line 128
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 130
    :cond_1
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 132
    :goto_1
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    const/4 v1, 0x4

    if-nez v0, :cond_2

    .line 133
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 135
    :cond_2
    iget-object v0, p2, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_2
    const/4 v0, 0x5

    .line 137
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    float-to-double v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V

    const/4 v0, 0x6

    .line 138
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    float-to-double v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V

    const/4 v0, 0x7

    .line 139
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x8

    .line 140
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x9

    .line 141
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xa

    .line 142
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xb

    .line 143
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 144
    iget v1, p2, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xd

    .line 145
    iget p2, p2, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    int-to-long v1, p2

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 113
    check-cast p2, Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/model/ViewingConfigDao_Impl$4;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "UPDATE OR ABORT `ViewingConfig` SET `id` = ?,`book_id` = ?,`text_align` = ?,`font_type` = ?,`font_size` = ?,`line_height` = ?,`font_weight` = ?,`letter_space` = ?,`word_space` = ?,`column_gap` = ?,`orientation` = ?,`page_margin` = ? WHERE `id` = ?"

    return-object v0
.end method
