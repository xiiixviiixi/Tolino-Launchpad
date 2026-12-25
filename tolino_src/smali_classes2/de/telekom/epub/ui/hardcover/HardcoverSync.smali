.class final Lde/telekom/epub/ui/hardcover/HardcoverSync;
.super Ljava/lang/Object;
.source "HardcoverSync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;,
        Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;,
        Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;
    }
.end annotation


# static fields
.field private static final REMATCH_MS:J = 0x240c8400L

.field private static final RUN_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "TOLINO_HARDCOVER"

.field private static running:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->RUN_LOCK:Ljava/lang/Object;

    .line 27
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 23
    sget-object v0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->RUN_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 23
    sput-boolean p0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z

    return p0
.end method

.method private static cleanTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 184
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 185
    :cond_5
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 186
    if-lez v0, :cond_12

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 187
    :cond_12
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isRunning()Z
    .registers 2

    .line 57
    sget-object v0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->RUN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    :try_start_3
    sget-boolean v1, Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z

    monitor-exit v0

    return v1

    .line 59
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private static loadLinks(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 2

    .line 269
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->links(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    .line 270
    :catchall_a
    move-exception p0

    .line 271
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static loadLocalBooks(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;",
            ">;"
        }
    .end annotation

    .line 191
    const-string v0, "TOLINO_HARDCOVER"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 192
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 193
    nop

    .line 194
    nop

    .line 196
    const/4 v3, 0x0

    :try_start_f
    const-string v4, "pageplace.db"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 197
    if-eqz p0, :cond_150

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1f

    goto/16 :goto_150

    .line 201
    :cond_1f
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_159

    .line 203
    :try_start_28
    const-string v5, "SELECT d.deliverableId, IFNULL(d.title, \'\'), IFNULL(d.progress, 0), IFNULL(d.currentPage, -1), IFNULL(d.pageCount, -1), IFNULL(d.isFinishedReading, 0), IFNULL(d.lastReadingDate, 0), IFNULL(d.contentPath, \'\'), IFNULL((SELECT group_concat(a.name, \', \') FROM allauthorPublishingRelations r JOIN author a ON a._id = r.fkeyAuthor WHERE r.fkeyPublishing = d.fkeyPublishing), \'\') FROM deliverables d WHERE d.hidden = 0"

    .line 210
    invoke-virtual {p0, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_2e
    .catchall {:try_start_28 .. :try_end_2e} :catchall_14c

    .line 211
    :cond_2e
    :goto_2e
    :try_start_2e
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_13d

    .line 212
    new-instance v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;

    invoke-direct {v6, v3}, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSync$1;)V

    .line 213
    const/4 v7, 0x0

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->deliverableId:Ljava/lang/String;

    .line 214
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    .line 215
    const/4 v8, 0x2

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getFloat(I)F

    move-result v8

    iput v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    .line 216
    const/4 v8, 0x3

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    iput v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    .line 217
    const/4 v8, 0x4

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    iput v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    .line 218
    const/4 v8, 0x5

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-eqz v8, :cond_63

    const/4 v7, 0x1

    :cond_63
    iput-boolean v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    .line 219
    const/4 v7, 0x6

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    .line 220
    const/4 v7, 0x7

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    .line 221
    const/16 v7, 0x8

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    .line 222
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    if-eqz v7, :cond_2e

    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_8c

    goto :goto_2e

    .line 223
    :cond_8c
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 224
    const-string v8, "tolino manual"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a1

    goto :goto_2e

    .line 225
    :cond_a1
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    if-eqz v7, :cond_b1

    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    const-string v8, "/Preinstalled/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_b1

    goto/16 :goto_2e

    .line 226
    :cond_b1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-static {v8}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    invoke-static {v8}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 227
    invoke-virtual {v2, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;

    .line 228
    if-nez v8, :cond_e0

    .line 229
    invoke-virtual {v2, v7, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13b

    .line 231
    :cond_e0
    nop

    .line 232
    iget-object v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    if-eqz v7, :cond_ed

    iget-object v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_101

    :cond_ed
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    if-eqz v7, :cond_101

    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    .line 233
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_101

    .line 234
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->deliverableId:Ljava/lang/String;

    iput-object v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->deliverableId:Ljava/lang/String;

    .line 235
    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    iput-object v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->contentPath:Ljava/lang/String;

    .line 237
    :cond_101
    iget-boolean v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    if-eqz v7, :cond_107

    iput-boolean v4, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    .line 238
    :cond_107
    iget v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    iget v9, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    cmpl-float v7, v7, v9

    if-lez v7, :cond_11b

    .line 239
    iget v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    iput v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    .line 240
    iget v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    iput v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    .line 241
    iget v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    iput v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    .line 243
    :cond_11b
    iget-wide v9, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    iget-wide v11, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    cmp-long v7, v9, v11

    if-lez v7, :cond_127

    iget-wide v9, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    iput-wide v9, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->lastRead:J

    .line 244
    :cond_127
    iget-object v7, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_13b

    iget-object v7, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_13b

    iget-object v6, v6, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    iput-object v6, v8, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;
    :try_end_13b
    .catchall {:try_start_2e .. :try_end_13b} :catchall_14a

    .line 246
    :cond_13b
    :goto_13b
    goto/16 :goto_2e

    .line 250
    :cond_13d
    if-eqz v5, :cond_144

    .line 252
    :try_start_13f
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_143

    .line 254
    goto :goto_144

    .line 253
    :catchall_143
    move-exception v0

    .line 256
    :cond_144
    :goto_144
    if-eqz p0, :cond_182

    .line 258
    :try_start_146
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_180

    goto :goto_17f

    .line 247
    :catchall_14a
    move-exception v3

    goto :goto_15d

    :catchall_14c
    move-exception v4

    move-object v5, v3

    move-object v3, v4

    goto :goto_15d

    .line 198
    :cond_150
    :goto_150
    :try_start_150
    const-string p0, "library database not found"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_155
    .catchall {:try_start_150 .. :try_end_155} :catchall_159

    .line 199
    nop

    .line 250
    nop

    .line 256
    nop

    .line 199
    return-object v1

    .line 247
    :catchall_159
    move-exception p0

    move-object v5, v3

    move-object v3, p0

    move-object p0, v5

    .line 248
    :goto_15d
    :try_start_15d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "could not read library: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_173
    .catchall {:try_start_15d .. :try_end_173} :catchall_18a

    .line 250
    if-eqz v5, :cond_17a

    .line 252
    :try_start_175
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_178
    .catchall {:try_start_175 .. :try_end_178} :catchall_179

    .line 254
    goto :goto_17a

    .line 253
    :catchall_179
    move-exception v0

    .line 256
    :cond_17a
    :goto_17a
    if-eqz p0, :cond_182

    .line 258
    :try_start_17c
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_17f
    .catchall {:try_start_17c .. :try_end_17f} :catchall_180

    .line 260
    :goto_17f
    goto :goto_182

    .line 259
    :catchall_180
    move-exception p0

    goto :goto_17f

    .line 263
    :cond_182
    :goto_182
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 264
    return-object v1

    .line 250
    :catchall_18a
    move-exception v0

    if-eqz v5, :cond_192

    .line 252
    :try_start_18d
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_190
    .catchall {:try_start_18d .. :try_end_190} :catchall_191

    .line 254
    goto :goto_192

    .line 253
    :catchall_191
    move-exception v1

    .line 256
    :cond_192
    :goto_192
    if-eqz p0, :cond_199

    .line 258
    :try_start_194
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_197
    .catchall {:try_start_194 .. :try_end_197} :catchall_198

    .line 260
    goto :goto_199

    .line 259
    :catchall_198
    move-exception p0

    .line 262
    :cond_199
    :goto_199
    goto :goto_19b

    :goto_19a
    throw v0

    :goto_19b
    goto :goto_19a
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 179
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 180
    :cond_5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pickBestBook(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 10

    .line 283
    const/4 p2, 0x0

    if-eqz p0, :cond_79

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_79

    .line 284
    :cond_b
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    nop

    .line 286
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_16
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const-string v4, ""

    const-string v5, "title"

    if-ge v2, v3, :cond_42

    .line 287
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 288
    if-nez v3, :cond_27

    goto :goto_3f

    .line 289
    :cond_27
    if-nez p2, :cond_2a

    move-object p2, v3

    .line 290
    :cond_2a
    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 291
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3f

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    return-object v3

    .line 286
    :cond_3f
    :goto_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 293
    :cond_42
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 294
    nop

    :goto_47
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_78

    .line 295
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 296
    if-nez v2, :cond_54

    goto :goto_75

    .line 297
    :cond_54
    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 298
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_75

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_74

    .line 299
    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_74

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_75

    .line 300
    :cond_74
    return-object v2

    .line 294
    :cond_75
    :goto_75
    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    .line 303
    :cond_78
    return-object p2

    .line 283
    :cond_79
    :goto_79
    return-object p2
.end method

.method static runAsync(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;)V
    .registers 6

    .line 63
    if-nez p0, :cond_3

    return-void

    .line 64
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 65
    sget-object v0, Lde/telekom/epub/ui/hardcover/HardcoverSync;->RUN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 66
    :try_start_a
    sget-boolean v1, Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z

    if-eqz v1, :cond_10

    monitor-exit v0

    return-void

    .line 67
    :cond_10
    const/4 v1, 0x1

    sput-boolean v1, Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z

    .line 68
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_30

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 70
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;

    invoke-direct {v3, p0, p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;Landroid/os/Handler;)V

    const-string p0, "HardcoverSync"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 100
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 101
    return-void

    .line 68
    :catchall_30
    move-exception p0

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p0
.end method

.method static runBlocking(Landroid/content/Context;)Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;
    .registers 24

    .line 104
    move-object/from16 v8, p0

    const-string v9, "): "

    new-instance v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;

    invoke-direct {v10}, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;-><init>()V

    .line 105
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 106
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->userId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 107
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1f6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1f

    goto/16 :goto_1f6

    .line 114
    :cond_1f
    const/4 v1, 0x0

    :try_start_20
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_26

    .line 117
    move v12, v0

    goto :goto_28

    .line 115
    :catchall_26
    move-exception v0

    .line 116
    const/4 v12, 0x0

    .line 118
    :goto_28
    if-gtz v12, :cond_33

    .line 119
    const-string v0, "Hardcover account ID is missing. Sign in again."

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    .line 120
    iget-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    .line 121
    return-object v10

    .line 123
    :cond_33
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->syncUnread(Landroid/content/Context;)Z

    move-result v0

    .line 124
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->privacy(Landroid/content/Context;)I

    move-result v13

    .line 125
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->loadLocalBooks(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    .line 126
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 127
    const/4 v3, 0x0

    :goto_45
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v15, 0x1

    if-ge v3, v4, :cond_6f

    .line 128
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;

    .line 129
    iget-boolean v5, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    if-nez v5, :cond_65

    iget v5, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_65

    iget v5, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    if-lez v5, :cond_64

    goto :goto_65

    :cond_64
    const/4 v15, 0x0

    .line 130
    :cond_65
    :goto_65
    if-nez v15, :cond_69

    if-eqz v0, :cond_6c

    :cond_69
    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    .line 132
    :cond_6f
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->total:I

    .line 133
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->loadLinks(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v7

    .line 134
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v16

    .line 135
    nop

    .line 136
    nop

    .line 137
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v17, 0x0

    :goto_91
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v4, "TOLINO_HARDCOVER"

    if-ge v6, v0, :cond_17f

    .line 138
    if-eqz v17, :cond_a0

    move-object v3, v4

    move v1, v5

    move-object v2, v7

    goto/16 :goto_182

    .line 139
    :cond_a0
    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;

    .line 141
    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v18, v3

    move v3, v12

    move-object/from16 v19, v4

    move v4, v13

    move/from16 v20, v5

    move-object v5, v7

    move/from16 v21, v6

    move-object/from16 v6, v18

    move-object/from16 v22, v7

    move-object/from16 v7, v16

    :try_start_bb
    invoke-static/range {v1 .. v7}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->syncBook(Landroid/content/Context;Ljava/lang/String;IILorg/json/JSONObject;Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;Ljava/lang/String;)Z

    move-result v0

    .line 142
    if-eqz v0, :cond_c6

    iget v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->updated:I

    add-int/2addr v0, v15

    iput v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->updated:I
    :try_end_c6
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_bb .. :try_end_c6} :catch_160
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_bb .. :try_end_c6} :catch_12d
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_c6} :catch_fa
    .catchall {:try_start_bb .. :try_end_c6} :catchall_ca

    .line 158
    :cond_c6
    move/from16 v5, v20

    goto/16 :goto_16d

    .line 154
    :catchall_ca
    move-exception v0

    .line 155
    move/from16 v1, v20

    add-int/lit8 v5, v1, 0x1

    .line 156
    iget v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    add-int/2addr v1, v15

    iput v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sync error ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v18

    iget-object v2, v2, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v19

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_16d

    .line 150
    :catch_fa
    move-exception v0

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    move/from16 v1, v20

    .line 151
    add-int/lit8 v5, v1, 0x1

    .line 152
    iget v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    add-int/2addr v1, v15

    iput v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sync network error ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15f

    .line 146
    :catch_12d
    move-exception v0

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    move/from16 v1, v20

    .line 147
    add-int/lit8 v5, v1, 0x1

    .line 148
    iget v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    add-int/2addr v1, v15

    iput v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->errors:I

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sync book failed ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :goto_15f
    goto :goto_16d

    .line 143
    :catch_160
    move-exception v0

    move/from16 v1, v20

    .line 144
    nop

    .line 145
    invoke-virtual {v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    .line 158
    move v5, v1

    const/16 v17, 0x1

    .line 159
    :goto_16d
    rem-int/lit8 v6, v21, 0x3

    const/4 v0, 0x2

    if-ne v6, v0, :cond_178

    move-object/from16 v2, v22

    invoke-static {v8, v2}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->saveLinks(Landroid/content/Context;Lorg/json/JSONObject;)V

    goto :goto_17a

    :cond_178
    move-object/from16 v2, v22

    .line 137
    :goto_17a
    add-int/lit8 v6, v21, 0x1

    move-object v7, v2

    goto/16 :goto_91

    :cond_17f
    move-object v3, v4

    move v1, v5

    move-object v2, v7

    .line 161
    :goto_182
    invoke-static {v8, v2}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->saveLinks(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 162
    if-eqz v17, :cond_18c

    .line 163
    iget-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    goto :goto_1d1

    .line 165
    :cond_18c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 166
    const-string v2, "Synced "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->total:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " book"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    iget v2, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->total:I

    if-eq v2, v15, :cond_1ab

    const-string v2, "s"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    :cond_1ab
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->updated:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " updated"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    if-lez v1, :cond_1cb

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :cond_1cb
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    .line 172
    :goto_1d1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v8, v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->setLastSync(Landroid/content/Context;J)V

    .line 173
    iget-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    invoke-static {v8, v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->setLastResult(Landroid/content/Context;Ljava/lang/String;)V

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sync done: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    return-object v10

    .line 108
    :cond_1f6
    :goto_1f6
    const-string v0, "Not signed in."

    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    .line 109
    iput-object v0, v10, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    .line 110
    return-object v10
.end method

.method private static saveLinks(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 2

    .line 277
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->setLinks(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 279
    goto :goto_9

    .line 278
    :catchall_8
    move-exception p0

    .line 280
    :goto_9
    return-void
.end method

.method private static syncBook(Landroid/content/Context;Ljava/lang/String;IILorg/json/JSONObject;Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;Ljava/lang/String;)Z
    .registers 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 309
    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    invoke-static {v6}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    invoke-static {v6}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 310
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 311
    if-nez v6, :cond_38

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 312
    :cond_38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 313
    const-string v9, "no_match"

    const/4 v10, 0x0

    invoke-virtual {v6, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    const-string v12, "ts"

    if-eqz v11, :cond_57

    .line 314
    const-wide/16 v13, 0x0

    invoke-virtual {v6, v12, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 315
    sub-long v13, v7, v13

    const-wide/32 v15, 0x240c8400

    cmp-long v11, v13, v15

    if-gez v11, :cond_57

    return v10

    .line 317
    :cond_57
    const-string v11, "book_id"

    invoke-virtual {v6, v11, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 319
    iget-boolean v14, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    if-nez v14, :cond_7d

    iget v14, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    const v17, 0x3f7eb852    # 0.995f

    cmpl-float v14, v14, v17

    if-ltz v14, :cond_6b

    goto :goto_7d

    .line 320
    :cond_6b
    iget v14, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    const v17, 0x3a83126f    # 0.001f

    cmpl-float v14, v14, v17

    if-gtz v14, :cond_7b

    iget v14, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    if-lez v14, :cond_79

    goto :goto_7b

    .line 321
    :cond_79
    const/4 v14, 0x1

    goto :goto_7e

    .line 320
    :cond_7b
    :goto_7b
    const/4 v14, 0x2

    goto :goto_7e

    .line 319
    :cond_7d
    :goto_7d
    const/4 v14, 0x3

    .line 323
    :goto_7e
    nop

    .line 324
    const-string v10, "pages"

    const-string v15, "id"

    if-gtz v13, :cond_d5

    .line 325
    iget-object v13, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    .line 326
    invoke-static {v13}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v1, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    .line 325
    invoke-static {v0, v13, v1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->searchBooks(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 327
    iget-object v13, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    iget-object v0, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->authors:Ljava/lang/String;

    invoke-static {v1, v13, v0}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->pickBestBook(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 328
    if-nez v0, :cond_a7

    .line 329
    const/4 v0, 0x1

    invoke-virtual {v6, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 330
    invoke-virtual {v6, v12, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 331
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 332
    const/4 v1, 0x0

    return v1

    .line 334
    :cond_a7
    const/4 v1, 0x0

    invoke-virtual {v0, v15, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 335
    if-gtz v13, :cond_b9

    .line 336
    const/4 v0, 0x1

    invoke-virtual {v6, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 337
    invoke-virtual {v6, v12, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 338
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 339
    return v1

    .line 341
    :cond_b9
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 342
    invoke-virtual {v6, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 343
    iget-object v7, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->title:Ljava/lang/String;

    const-string v8, "title"

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v6, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 345
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d6

    .line 324
    :cond_d5
    const/4 v1, 0x0

    .line 348
    :goto_d6
    const-string v0, "user_book_id"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 349
    const-string v8, "last_status"

    invoke-virtual {v6, v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 350
    const-string v11, "read_id"

    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 351
    const-string v1, "last_page"

    move/from16 v19, v9

    const/4 v9, -0x1

    invoke-virtual {v6, v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v20

    .line 352
    const-string v9, "started_at"

    const-string v4, ""

    invoke-virtual {v6, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 353
    const-string v3, "edition_id"

    move-object/from16 v24, v1

    move-object/from16 v23, v5

    const/4 v5, 0x0

    invoke-virtual {v6, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 354
    invoke-virtual {v6, v10, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v25

    .line 355
    move-object/from16 v26, v3

    const-string v3, "privacy"

    move-object/from16 v27, v10

    invoke-virtual {v6, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 356
    if-eq v10, v2, :cond_118

    if-lez v7, :cond_118

    .line 358
    const/4 v5, 0x0

    goto :goto_11a

    .line 361
    :cond_118
    move/from16 v5, v19

    :goto_11a
    const-string v10, "user_book_reads"

    if-lez v7, :cond_131

    if-eq v5, v14, :cond_121

    goto :goto_131

    :cond_121
    move-object/from16 v5, p1

    move-object/from16 v2, p4

    move-object/from16 v19, v4

    move-object/from16 v29, v10

    move-object/from16 v3, v23

    move-object/from16 v8, v24

    move-object/from16 v4, v26

    goto/16 :goto_1c5

    .line 362
    :cond_131
    :goto_131
    move-object/from16 v5, p1

    move-object/from16 v19, v3

    invoke-static {v5, v13, v14, v2, v1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->upsertUserBook(Ljava/lang/String;IIII)Lorg/json/JSONObject;

    move-result-object v3

    .line 364
    if-eqz v3, :cond_1b9

    .line 365
    invoke-virtual {v3, v15, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 366
    nop

    .line 367
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 368
    if-eqz v3, :cond_182

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v28

    if-lez v28, :cond_182

    .line 369
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v28

    move-object/from16 v29, v10

    const/16 v18, 0x1

    add-int/lit8 v10, v28, -0x1

    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 370
    if-eqz v3, :cond_184

    .line 371
    invoke-virtual {v3, v15, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 372
    const-string v10, "progress_pages"

    move/from16 v28, v12

    const/4 v12, -0x1

    invoke-virtual {v3, v10, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 373
    if-ltz v10, :cond_16d

    move/from16 v20, v10

    .line 374
    :cond_16d
    invoke-virtual {v3, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 375
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_17b

    move-object v10, v3

    move/from16 v3, v20

    goto :goto_17f

    :cond_17b
    move/from16 v3, v20

    move-object/from16 v10, v22

    :goto_17f
    move/from16 v12, v28

    goto :goto_188

    .line 368
    :cond_182
    move-object/from16 v29, v10

    .line 378
    :cond_184
    move/from16 v3, v20

    move-object/from16 v10, v22

    :goto_188
    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 379
    invoke-virtual {v6, v8, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 380
    invoke-virtual {v6, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 381
    move-object/from16 v8, v24

    invoke-virtual {v6, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 382
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v20

    if-lez v20, :cond_19f

    invoke-virtual {v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 383
    :cond_19f
    move/from16 v20, v3

    move-object/from16 v3, v19

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 384
    move-object/from16 v2, p4

    move-object/from16 v19, v4

    move-object/from16 v3, v23

    move-object/from16 v4, v26

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 385
    move-object/from16 v22, v10

    const/16 p3, 0x1

    move v10, v7

    move/from16 v7, v20

    goto :goto_1ca

    .line 364
    :cond_1b9
    move-object/from16 v2, p4

    move-object/from16 v19, v4

    move-object/from16 v29, v10

    move-object/from16 v3, v23

    move-object/from16 v8, v24

    move-object/from16 v4, v26

    .line 389
    :goto_1c5
    move v10, v7

    move/from16 v7, v20

    const/16 p3, 0x0

    :goto_1ca
    move-object/from16 v24, v8

    const/4 v8, 0x2

    if-eq v14, v8, :cond_1d2

    const/4 v8, 0x3

    if-ne v14, v8, :cond_2f1

    .line 391
    :cond_1d2
    if-lez v25, :cond_1e2

    if-gtz v1, :cond_1d7

    goto :goto_1e2

    :cond_1d7
    move/from16 v8, p2

    move-object/from16 v23, v0

    move-object/from16 v21, v9

    move-object/from16 v20, v11

    move/from16 v0, v25

    goto :goto_216

    .line 392
    :cond_1e2
    :goto_1e2
    move/from16 v8, p2

    move/from16 p0, v1

    invoke-static {v5, v13, v8}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->findDefaultEdition(Ljava/lang/String;II)Lorg/json/JSONObject;

    move-result-object v1

    .line 393
    move-object/from16 v21, v9

    move-object/from16 v20, v11

    const/4 v11, 0x0

    invoke-virtual {v1, v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 394
    move-object/from16 v23, v0

    move-object/from16 v0, v27

    invoke-virtual {v1, v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 395
    if-lez v9, :cond_205

    .line 396
    nop

    .line 397
    invoke-virtual {v6, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 398
    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_207

    .line 395
    :cond_205
    move/from16 v9, p0

    .line 400
    :goto_207
    if-lez v1, :cond_213

    .line 401
    nop

    .line 402
    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 403
    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move v0, v1

    move v1, v9

    goto :goto_216

    .line 400
    :cond_213
    move v1, v9

    move/from16 v0, v25

    .line 406
    :goto_216
    if-lez v0, :cond_2f1

    .line 407
    move-object/from16 v4, p5

    move-object/from16 v9, v19

    iget-boolean v11, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->finished:Z

    const/high16 v19, 0x3f800000    # 1.0f

    if-eqz v11, :cond_225

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_227

    :cond_225
    iget v11, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->progress:F

    .line 408
    :goto_227
    iget v2, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    if-lez v2, :cond_23b

    iget v2, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    if-ltz v2, :cond_23b

    .line 409
    iget v2, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->currentPage:I

    int-to-float v2, v2

    iget v4, v4, Lde/telekom/epub/ui/hardcover/HardcoverSync$Book;->pageCount:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    .line 410
    cmpl-float v4, v2, v11

    if-lez v4, :cond_23b

    move v11, v2

    .line 412
    :cond_23b
    cmpl-float v2, v11, v19

    if-lez v2, :cond_240

    goto :goto_242

    :cond_240
    move/from16 v19, v11

    .line 413
    :goto_242
    const/4 v2, 0x0

    cmpg-float v4, v19, v2

    if-gez v4, :cond_249

    const/16 v19, 0x0

    .line 414
    :cond_249
    const/4 v2, 0x3

    if-ne v14, v2, :cond_24e

    .line 415
    move v2, v0

    goto :goto_255

    :cond_24e
    int-to-float v2, v0

    mul-float v19, v19, v2

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 416
    :goto_255
    if-gez v2, :cond_258

    const/4 v2, 0x0

    .line 417
    :cond_258
    if-le v2, v0, :cond_25b

    goto :goto_25c

    :cond_25b
    move v0, v2

    .line 418
    :goto_25c
    if-lez v0, :cond_2f1

    if-lez v12, :cond_262

    if-eq v0, v7, :cond_2f1

    .line 419
    :cond_262
    if-gtz v10, :cond_2ac

    .line 420
    invoke-static {v5, v13, v8}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->findUserBook(Ljava/lang/String;II)Lorg/json/JSONObject;

    move-result-object v2

    .line 421
    if-eqz v2, :cond_2a8

    .line 422
    const/4 v4, 0x0

    invoke-virtual {v2, v15, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 423
    move-object/from16 v4, v23

    invoke-virtual {v6, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 424
    move-object/from16 v4, v29

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 425
    if-eqz v2, :cond_2a4

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_2a4

    .line 426
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v7, 0x1

    sub-int/2addr v4, v7

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 427
    if-eqz v2, :cond_2a1

    .line 428
    invoke-virtual {v2, v15, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 429
    move-object/from16 v4, v21

    invoke-virtual {v2, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 430
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2af

    move-object/from16 v22, v2

    goto :goto_2af

    .line 427
    :cond_2a1
    move-object/from16 v4, v21

    goto :goto_2af

    .line 425
    :cond_2a4
    move-object/from16 v4, v21

    const/4 v7, 0x1

    goto :goto_2af

    .line 421
    :cond_2a8
    move-object/from16 v4, v21

    const/4 v7, 0x1

    goto :goto_2af

    .line 419
    :cond_2ac
    move-object/from16 v4, v21

    const/4 v7, 0x1

    .line 435
    :cond_2af
    :goto_2af
    if-lez v10, :cond_2f1

    .line 436
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2ba

    move-object/from16 v2, v22

    goto :goto_2bc

    :cond_2ba
    move-object/from16 v2, p6

    .line 438
    :goto_2bc
    if-gtz v12, :cond_2c9

    .line 439
    invoke-static {v5, v10, v1, v0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->createRead(Ljava/lang/String;IIILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 441
    if-eqz v1, :cond_2cd

    invoke-virtual {v1, v15, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    goto :goto_2cd

    .line 443
    :cond_2c9
    invoke-static {v5, v12, v1, v0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->updateRead(Ljava/lang/String;IIILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 446
    :cond_2cd
    :goto_2cd
    if-eqz v1, :cond_2dc

    .line 447
    if-gtz v12, :cond_2d5

    invoke-virtual {v1, v15, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 448
    :cond_2d5
    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 449
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 451
    :cond_2dc
    nop

    .line 452
    move-object/from16 v1, v20

    invoke-virtual {v6, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 453
    move-object/from16 v1, v24

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 454
    invoke-virtual {v6, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 455
    move-object/from16 v0, p4

    invoke-virtual {v0, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 456
    const/4 v15, 0x1

    goto :goto_2f3

    .line 461
    :cond_2f1
    move/from16 v15, p3

    :goto_2f3
    return v15
.end method
