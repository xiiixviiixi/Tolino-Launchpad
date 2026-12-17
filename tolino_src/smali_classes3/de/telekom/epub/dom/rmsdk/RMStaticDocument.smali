.class public Lde/telekom/epub/dom/rmsdk/RMStaticDocument;
.super Lde/telekom/epub/dom/rmsdk/RMDocument;
.source "RMStaticDocument.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private pageDimensions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;"
        }
    .end annotation
.end field

.field private final pkDeliverable:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;J)V
    .locals 1

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    .line 47
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->setName(Ljava/lang/String;)V

    .line 48
    iput-wide p2, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    return-void
.end method

.method private collectPageDimensions()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->collectPageDimensionsFromDB()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 59
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 60
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->collectPageDimensionsFromDocument()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->storePageDimensionsToDB()V

    :cond_1
    return-void
.end method

.method private collectPageDimensionsFromDB()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Collectioning page dimensions from DB..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->getPageDimensions()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private collectPageDimensionsFromDocument()Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Collections page dimensions..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->getPageCount()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 83
    new-array v1, v0, [Lde/telekom/epub/dom/PageDimension;

    .line 84
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v0}, Ljava/util/HashMap;-><init>(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    .line 86
    new-instance v12, Lde/telekom/epub/dom/PageDimension;

    int-to-double v6, v4

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lde/telekom/epub/dom/PageDimension;-><init>(DDD)V

    aput-object v12, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 88
    :cond_1
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v4

    invoke-virtual {v4, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->nativeGetAllPageDimensions([Lde/telekom/epub/dom/PageDimension;)V

    :goto_1
    if-ge v3, v0, :cond_2

    .line 91
    aget-object v4, v1, v3

    .line 92
    invoke-virtual {v4}, Lde/telekom/epub/dom/PageDimension;->getPageNumber()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 95
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 96
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Collections page dimensions done!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v2
.end method

.method private convertMapToPageDimensionCv(Ljava/util/Map;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 103
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_1

    .line 106
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 111
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 112
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 113
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/PageDimension;

    .line 114
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 115
    iget-wide v3, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "fkeyDeliverable"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 116
    invoke-virtual {v1}, Lde/telekom/epub/dom/PageDimension;->getPageNumber()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-string v4, "pageNumber"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 117
    invoke-virtual {v1}, Lde/telekom/epub/dom/PageDimension;->getWidth()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-string v4, "width"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 118
    invoke-virtual {v1}, Lde/telekom/epub/dom/PageDimension;->getHeight()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v3, "height"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 119
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPageDimensions()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;"
        }
    .end annotation

    .line 133
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    cmp-long v5, v0, v3

    if-nez v5, :cond_0

    return-object v2

    .line 138
    :cond_0
    :try_start_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iget-wide v3, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->selectPageDimensions(J)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_3

    .line 139
    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 142
    :cond_1
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->pageDimensionsMapFrom(Landroid/database/Cursor;)Ljava/util/Map;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 145
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object v1

    :catchall_0
    move-exception v1

    move-object v2, v0

    goto :goto_1

    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_4
    return-object v2

    :catchall_1
    move-exception v1

    :goto_1
    if-eqz v2, :cond_5

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 147
    :cond_5
    throw v1
.end method

.method private storePageDimensionsToDB()V
    .locals 5

    .line 177
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_1

    .line 180
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    invoke-direct {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->convertMapToPageDimensionCv(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    .line 184
    sget-object v0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not encode page dimensions!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 187
    :cond_1
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 189
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 191
    iget-wide v3, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pkDeliverable:J

    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->deletePageDimensions(J)I

    .line 193
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ContentValues;

    const-string v3, "pageDimensions"

    const-string v4, "null"

    .line 194
    invoke-virtual {v2, v3, v4, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_0

    .line 196
    :cond_2
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 197
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public getPageDimension(D)Lde/telekom/epub/dom/PageDimension;
    .locals 1

    .line 128
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->pageDimensions:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/dom/PageDimension;

    return-object p1
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    invoke-super/range {p0 .. p6}, Lde/telekom/epub/dom/rmsdk/RMDocument;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 168
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->collectPageDimensions()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    invoke-super/range {p0 .. p5}, Lde/telekom/epub/dom/rmsdk/RMDocument;->open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 156
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;->collectPageDimensions()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
