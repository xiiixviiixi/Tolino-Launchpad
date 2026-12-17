.class public Lde/telekom/epub/business/service/HelperCursorToBean;
.super Ljava/lang/Object;
.source "HelperCursorToBean.java"


# static fields
.field private static final INVALID_INDEX:I = -0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static areAuthorPropertiesSet(Lde/telekom/epub/business/beans/BeanAuthor;)Z
    .locals 2

    .line 674
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 675
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 677
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getLastName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getLastName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 679
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getFirstName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getFirstName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;
    .locals 5

    if-eqz p0, :cond_5

    .line 82
    new-instance v0, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanAuthor;-><init>()V

    const-string v1, "_id"

    .line 83
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 85
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "name"

    .line 87
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 89
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanAuthor;->setName(Ljava/lang/String;)V

    :cond_1
    const-string v1, "firstName"

    .line 91
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 93
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanAuthor;->setFirstName(Ljava/lang/String;)V

    :cond_2
    const-string v1, "lastName"

    .line 95
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 97
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanAuthor;->setLastName(Ljava/lang/String;)V

    :cond_3
    const-string/jumbo v1, "sortableName"

    .line 99
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 101
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanAuthor;->setNameSortable(Ljava/lang/String;)V

    :cond_4
    return-object v0

    .line 80
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static authorsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 114
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 116
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v1

    .line 117
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method public static bookmarksBrowserFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation

    .line 1299
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1300
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "_id"

    .line 1301
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const-string/jumbo v2, "title"

    .line 1302
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string/jumbo v3, "url"

    .line 1303
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "createDate"

    .line 1304
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "lastUsageDate"

    .line 1305
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v1, v6, :cond_1

    if-eq v3, v6, :cond_1

    if-eq v2, v6, :cond_1

    if-eq v4, v6, :cond_1

    if-ne v5, v6, :cond_0

    goto :goto_0

    .line 1312
    :cond_0
    new-instance v6, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {v6}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;-><init>()V

    .line 1313
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 1314
    invoke-virtual {v6, v7, v8}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setPrimaryKey(J)V

    .line 1315
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1316
    invoke-virtual {v6, v7}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setTitle(Ljava/lang/String;)V

    .line 1317
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1318
    invoke-virtual {v6, v7}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setUrl(Ljava/lang/String;)V

    .line 1319
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 1320
    invoke-virtual {v6, v7, v8}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setCreationDate(J)V

    .line 1321
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 1322
    invoke-virtual {v6, v7, v8}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setLastUsageDate(J)V

    .line 1323
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1324
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    .line 1308
    :cond_1
    :goto_0
    const-class p0, Lde/telekom/epub/business/service/HelperCursorToBean;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "invalid cursor columns"

    invoke-static {p0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static collectionDeliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollectionDeliverable;
    .locals 7

    if-eqz p0, :cond_b

    .line 143
    new-instance v0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;-><init>()V

    const-string v1, "_id"

    .line 144
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 146
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "fkeyCollectionId"

    .line 148
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 150
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setfKeyCollection(J)V

    :cond_1
    const-string v1, "fkeyDeliverableId"

    .line 152
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 154
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setfKeyDeliverable(J)V

    :cond_2
    const-string v1, "fkeyUuid"

    .line 156
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 158
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setfKeyUuid(J)V

    :cond_3
    const-string v1, "isDeleted"

    .line 160
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_5

    .line 162
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setDeleted(Z)V

    :cond_5
    const-string v1, "modified"

    .line 164
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 166
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setModified(J)V

    :cond_6
    const-string v1, "id"

    .line 168
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_7

    .line 170
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setServerId(J)V

    :cond_7
    const-string v1, "revision"

    .line 172
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 174
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setRevision(Ljava/lang/String;)V

    :cond_8
    const-string v1, "isDirty"

    .line 176
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_a

    .line 178
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    if-ne p0, v4, :cond_9

    const/4 v3, 0x1

    :cond_9
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->setDirty(Z)V

    :cond_a
    return-object v0

    .line 141
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static collectionDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollectionDeliverable;",
            ">;"
        }
    .end annotation

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 132
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionDeliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    move-result-object v1

    .line 133
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method public static collectionFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 5

    if-eqz p0, :cond_a

    .line 192
    new-instance v0, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    const-string v1, "_id"

    .line 193
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 195
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "collectionName"

    .line 197
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 199
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    :cond_1
    const-string v1, "lastModified"

    .line 201
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 203
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setLastModified(J)V

    :cond_2
    const-string v1, "countDeliverables"

    .line 205
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 207
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollections;->setItemCount(I)V

    :cond_3
    const-string v1, "category"

    .line 209
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 211
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollections;->setCategory(Ljava/lang/String;)V

    :cond_4
    const-string v1, "isIntentionalEmpty"

    .line 213
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_6

    .line 215
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_5

    const/4 v1, 0x1

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollections;->setIntentionalEmpty(Z)V

    :cond_6
    const-string v1, "isDeleted"

    .line 217
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 219
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_7

    const/4 v3, 0x1

    :cond_7
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanCollections;->setIsDeleted(Z)Z

    :cond_8
    const-string v1, "asterixId"

    .line 221
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_9

    .line 223
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanCollections;->setAsterixId(I)V

    :cond_9
    return-object v0

    .line 190
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static collectionsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 236
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 238
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->collectionFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v1

    .line 239
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method public static commentListFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 253
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_6

    const-string v2, "_id"

    .line 255
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string v3, "deliverableId"

    .line 256
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string/jumbo v4, "uuid"

    .line 257
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "fkeyDeliverable"

    .line 258
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "rmsdkPosition"

    .line 259
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "endPosition"

    .line 260
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "markerComment"

    .line 261
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "markedBookText"

    .line 262
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    const-string v10, "lastEdited"

    .line 263
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    const-string v11, "revision"

    .line 264
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    .line 265
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    const-string v13, "dirty"

    .line 266
    invoke-interface {v0, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    const-string v14, "deleted"

    .line 267
    invoke-interface {v0, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 269
    invoke-interface/range {p0 .. p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 270
    :goto_0
    invoke-interface/range {p0 .. p0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v15

    if-nez v15, :cond_5

    .line 271
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    .line 272
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 273
    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_4

    move/from16 v17, v7

    .line 274
    new-instance v7, Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {v7}, Lde/telekom/epub/business/beans/BeanComment;-><init>()V

    .line 275
    invoke-virtual {v7, v15, v6}, Lde/telekom/epub/business/beans/BeanComment;->setRange(Ljava/lang/String;Ljava/lang/String;)V

    move v6, v14

    .line 276
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v7, v14, v15}, Lde/telekom/epub/business/beans/BeanComment;->setPrimaryKey(J)V

    .line 277
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v7, v14, v15}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverablePrimaryKey(J)V

    .line 278
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverableId(Ljava/lang/String;)V

    .line 279
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setUuid(Ljava/lang/String;)V

    .line 280
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_1

    const-string v15, "null"

    .line 281
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_0

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1

    :cond_0
    const/4 v14, 0x0

    .line 284
    :cond_1
    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerComment(Ljava/lang/String;)V

    .line 285
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setMarkedBookText(Ljava/lang/String;)V

    .line 286
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v7, v14, v15}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    .line 287
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setRevision(Ljava/lang/String;)V

    .line 288
    invoke-interface {v0, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_2

    const/4 v14, 0x1

    goto :goto_1

    :cond_2
    const/4 v14, 0x0

    :goto_1
    invoke-virtual {v7, v14}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    .line 289
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    if-ne v14, v15, :cond_3

    goto :goto_2

    :cond_3
    const/4 v15, 0x0

    :goto_2
    invoke-virtual {v7, v15}, Lde/telekom/epub/business/beans/BeanComment;->setDeleted(Z)V

    .line 290
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v7, v14, v15}, Lde/telekom/epub/business/beans/BeanComment;->setId(J)V

    .line 291
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    move/from16 v17, v7

    move v6, v14

    .line 294
    :goto_3
    invoke-interface/range {p0 .. p0}, Landroid/database/Cursor;->moveToNext()Z

    move v14, v6

    move/from16 v6, v16

    move/from16 v7, v17

    goto/16 :goto_0

    .line 296
    :cond_5
    invoke-interface/range {p0 .. p0}, Landroid/database/Cursor;->close()V

    :cond_6
    return-object v1
.end method

.method private static createColumnIndizes(Landroid/database/Cursor;)[I
    .locals 3

    const/16 v0, 0xc

    new-array v0, v0, [I

    const-string v1, "_id"

    .line 304
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const-string v1, "deliverableId"

    .line 305
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const-string v1, "frontCoverUrl"

    .line 306
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    aput v1, v0, v2

    const-string v1, "scaledCoverUrl"

    .line 307
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x3

    aput v1, v0, v2

    const-string/jumbo v1, "title"

    .line 308
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x4

    aput v1, v0, v2

    const-string v1, "name"

    .line 309
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x5

    aput v1, v0, v2

    const-string v1, "firstName"

    .line 310
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x6

    aput v1, v0, v2

    const-string v1, "lastName"

    .line 311
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x7

    aput v1, v0, v2

    const-string/jumbo v1, "type"

    .line 312
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x8

    aput v1, v0, v2

    const-string v1, "contentFormat"

    .line 313
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x9

    aput v1, v0, v2

    const-string v1, "contentPath"

    .line 314
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xa

    aput v1, v0, v2

    const-string v1, "isFinishedReading"

    .line 315
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    const/16 v1, 0xb

    aput p0, v0, v1

    return-object v0
.end method

.method public static deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 9

    if-eqz p0, :cond_40

    .line 328
    new-instance v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    const-string v1, "deliverableId"

    .line 329
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 331
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    :cond_0
    const-string/jumbo v1, "transactionId"

    .line 333
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 335
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTransactionId(Ljava/lang/String;)V

    :cond_1
    const-string/jumbo v1, "uuid"

    .line 337
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 339
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setUuid(Ljava/lang/String;)V

    :cond_2
    const-string/jumbo v1, "title"

    .line 341
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 343
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTitle(Ljava/lang/String;)V

    :cond_3
    const-string v1, "contentFormat"

    .line 345
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 347
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setType(I)V

    :cond_4
    const-string v1, "bookmarkPosition"

    .line 349
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_5

    .line 351
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    :cond_5
    const-string v1, "lastReadingDate"

    .line 353
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 355
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastReadDate(J)V

    :cond_6
    const-string v1, "purchaseDate"

    .line 357
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_7

    .line 359
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPurchaseDate(J)V

    :cond_7
    const-string v1, "publishingDate"

    .line 361
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 363
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublicationDate(J)V

    :cond_8
    const-string v1, "isContentEncrypted"

    .line 365
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_a

    .line 367
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_9

    const/4 v1, 0x1

    goto :goto_0

    :cond_9
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentTolinoEncrypted(Z)V

    :cond_a
    const-string v1, "isContentKoboEncrypted"

    .line 369
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_c

    .line 371
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_b

    const/4 v1, 0x1

    goto :goto_1

    :cond_b
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentKoboEncrypted(Z)V

    :cond_c
    const-string v1, "contentIsPreview"

    .line 373
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_e

    .line 375
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_d

    const/4 v1, 0x1

    goto :goto_2

    :cond_d
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPreview(Z)V

    :cond_e
    const-string v1, "hidden"

    .line 377
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_f

    .line 379
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    .line 380
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setHidden(Z)V

    :cond_f
    const-string v1, "screenOrientation"

    .line 382
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_10

    .line 384
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 385
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastScreenOrientation(I)V

    :cond_10
    const-string v1, "scaledCoverUrl"

    .line 387
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_11

    .line 389
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setScaledcoverUrl(Ljava/lang/String;)V

    :cond_11
    const-string v1, "frontCoverUrl"

    .line 391
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_12

    .line 393
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFrontcoverUrl(Ljava/lang/String;)V

    :cond_12
    const-string v1, "contentPreviewUrl"

    .line 395
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_13

    .line 397
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPreviewUrl(Ljava/lang/String;)V

    :cond_13
    const-string v1, "contentPath"

    .line 399
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_14

    .line 401
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    :cond_14
    const-string v1, "contentSourceTypes"

    .line 403
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_15

    .line 405
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentSourceTypesRaw(I)V

    :cond_15
    const-string v1, "abstract"

    .line 407
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_16

    .line 409
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setAbstract(Ljava/lang/String;)V

    :cond_16
    const-string v1, "fkeyPublishing"

    .line 411
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_17

    .line 413
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFKeyPublishing(J)V

    :cond_17
    const-string v1, "_id"

    .line 415
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_18

    .line 417
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPrimaryKey(J)V

    :cond_18
    const-string/jumbo v1, "type"

    .line 420
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_19

    .line 422
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 423
    invoke-static {v1}, Lde/telekom/epub/business/types/PublishingType;->fromInt(I)Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_19
    const-string v1, "numberOfPublishingChildren"

    .line 426
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1a

    .line 428
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 429
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setNumberOfPublishingElements(I)V

    :cond_1a
    const-string v1, "pkOfflineEdata"

    .line 432
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1b

    .line 434
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-eqz v1, :cond_1b

    .line 436
    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setOfflineEdataPrimaryKey(J)V

    :cond_1b
    const-string v1, "fontSize"

    .line 440
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1c

    .line 442
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPreferredFontSize(I)V

    :cond_1c
    const-string v1, "fontType"

    .line 445
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1d

    .line 447
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 448
    invoke-static {v1}, Lde/telekom/epub/ui/types/FontType;->forShortName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPreferredFontType(Lde/telekom/epub/ui/types/FontType;)V

    :cond_1d
    const-string v1, "fontLineheight"

    .line 451
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1e

    .line 453
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->fromValue(F)Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPreferredLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    :cond_1e
    const-string/jumbo v1, "textAlignType"

    .line 456
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1f

    .line 458
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/types/TextAlignType;->fromString(Ljava/lang/String;)Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPreferredTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    :cond_1f
    const-string/jumbo v1, "textFrameSize"

    .line 461
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_20

    .line 463
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/types/FrameSizeType;->fromDp(I)Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPreferredFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    :cond_20
    const-string v1, "pageCount"

    .line 465
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_21

    .line 467
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    :cond_21
    const-string v1, "currentPage"

    .line 469
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_22

    .line 471
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    :cond_22
    const-string v1, "contentChecksum"

    .line 473
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_23

    .line 475
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentChecksum(Ljava/lang/String;)V

    :cond_23
    const-string v1, "defaultCover"

    .line 477
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_25

    .line 479
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_24

    const/4 v1, 0x1

    goto :goto_3

    :cond_24
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDefaultCover(Z)V

    :cond_25
    const-string v1, "coverNeedsSync"

    .line 481
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_27

    .line 483
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_26

    const/4 v1, 0x1

    goto :goto_4

    :cond_26
    const/4 v1, 0x0

    :goto_4
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCoverNeedsSync(Z)V

    :cond_27
    const-string v1, "coverLastModified"

    .line 485
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_28

    .line 487
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCoverLastModified(J)V

    :cond_28
    const-string/jumbo v1, "showEpub3Warning"

    .line 489
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_29

    .line 491
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setShowEpub3Warning(I)V

    :cond_29
    const-string v1, "isFinishedReading"

    .line 493
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2b

    .line 495
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_2a

    const/4 v1, 0x1

    goto :goto_5

    :cond_2a
    const/4 v1, 0x0

    :goto_5
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFinishedReading(Z)V

    :cond_2b
    const-string v1, "loanId"

    .line 497
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2c

    .line 499
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanId(Ljava/lang/String;)V

    :cond_2c
    const-string v1, "loanExpirationDate"

    .line 501
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2d

    .line 503
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    :cond_2d
    const-string v1, "bookmarkRevision"

    .line 505
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2e

    .line 507
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkRevision(Ljava/lang/String;)V

    :cond_2e
    const-string v1, "bookmarkId"

    .line 509
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2f

    .line 511
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkId(J)V

    :cond_2f
    const-string v1, "progress"

    .line 513
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_30

    .line 515
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setProgress(F)V

    :cond_30
    const-string v1, "bookmark_dirty"

    .line 517
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_32

    .line 519
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_31

    const/4 v1, 0x1

    goto :goto_6

    :cond_31
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDirty(Z)V

    :cond_32
    const-string v1, "configRenderingEngine"

    .line 521
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_33

    .line 523
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setConfigRenderingEngine(I)V

    :cond_33
    const-string v1, "hasAdobeDrm"

    .line 525
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_34

    .line 527
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setAdobeDrmStatus(I)V

    :cond_34
    const-string v1, "isAsterixContent"

    .line 529
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_36

    .line 531
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_35

    const/4 v1, 0x1

    goto :goto_7

    :cond_35
    const/4 v1, 0x0

    :goto_7
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setAsterixContent(Z)V

    :cond_36
    const-string v1, "isFamilyShareable"

    .line 533
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_38

    .line 535
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_37

    const/4 v1, 0x1

    goto :goto_8

    :cond_37
    const/4 v1, 0x0

    :goto_8
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFlaggedFamilyShareable(Z)V

    :cond_38
    const-string v1, "familyShareRelation"

    .line 537
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_39

    .line 539
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFamilyShareRelation(Ljava/lang/String;)V

    :cond_39
    const-string v1, "is_skoti_content"

    .line 542
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3b

    .line 544
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-ne v1, v4, :cond_3a

    const/4 v3, 0x1

    :cond_3a
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setIsSkotiContent(Z)V

    :cond_3b
    const-string/jumbo v1, "skoti_stable_book_id"

    .line 546
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3c

    .line 548
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 549
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setSkotiStableBookId(Ljava/lang/String;)V

    .line 550
    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->getAllSkotiChapterForStableBookId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setSkotiChaptersData(Ljava/util/List;)V

    :cond_3c
    const-string/jumbo v1, "skoti_open_until"

    .line 552
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3d

    .line 554
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setSkotiOpenUntil(Ljava/lang/String;)V

    :cond_3d
    const-string/jumbo v1, "skoti_reason_open_until"

    .line 556
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3e

    .line 558
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setSkotiReasonOpenUntil(Ljava/lang/String;)V

    :cond_3e
    const-string/jumbo v1, "skoti_offline_duration_days"

    .line 560
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3f

    .line 562
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setSkotiOfflineDurationDays(J)V

    .line 565
    :cond_3f
    invoke-static {v0, p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->getLitesFont(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    return-object p0

    .line 326
    :cond_40
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static deliverablesAndAuthorsFromDirty(Landroid/database/Cursor;J)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 635
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 638
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, -0x2

    const/4 v2, -0x2

    :cond_0
    if-ne v2, v1, :cond_1

    const-string v2, "_id"

    .line 641
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    :cond_1
    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    .line 644
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v3

    const-wide/16 v4, -0x1

    .line 645
    invoke-virtual {v3, v4, v5}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKey(J)V

    .line 646
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 647
    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 648
    invoke-static {v3}, Lde/telekom/epub/business/service/HelperCursorToBean;->areAuthorPropertiesSet(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 649
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->addAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)V

    goto :goto_0

    .line 652
    :cond_2
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v4

    .line 653
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    cmp-long v7, v5, p1

    if-nez v7, :cond_3

    const/4 v5, 0x1

    .line 654
    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrenReading(Z)V

    .line 656
    :cond_3
    invoke-static {v3}, Lde/telekom/epub/business/service/HelperCursorToBean;->areAuthorPropertiesSet(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 657
    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->addAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)V

    .line 659
    :cond_4
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    :cond_5
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 664
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public static deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 692
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 693
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 695
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method public static deliverablesFrom(Landroid/database/Cursor;J)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "J)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 712
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 713
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 715
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 716
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-nez v4, :cond_1

    const/4 v2, 0x1

    .line 717
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrenReading(Z)V

    .line 719
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 720
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_2
    return-object v0
.end method

.method public static dictionaryConfigurationForm(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;
    .locals 5

    if-eqz p0, :cond_5

    const/4 v0, 0x0

    .line 736
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 737
    new-instance v0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;-><init>()V

    const-string v1, "_id"

    .line 738
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 740
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "fkeyDeliverableId"

    .line 742
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 744
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setFkeyDeliverable(J)V

    :cond_1
    const-string v1, "selectedDictionary"

    .line 746
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 748
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedDictionary(Ljava/lang/String;)V

    :cond_2
    const-string v1, "isSelectedDictionarySwapped"

    .line 750
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 752
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    .line 753
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setDictionaryLanguageSwapped(Z)V

    :cond_3
    const-string v1, "selectedWordbook"

    .line 755
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 757
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedWordbook(Ljava/lang/String;)V

    .line 760
    :cond_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 733
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static dictionaryInfoFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 5

    if-eqz p0, :cond_11

    .line 769
    new-instance v0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;-><init>()V

    const-string v1, "_id"

    .line 770
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 772
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "dictionaryId"

    .line 774
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 776
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDictionaryId(J)V

    :cond_1
    const-string v1, "checksum"

    .line 778
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 780
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksum(Ljava/lang/String;)V

    :cond_2
    const-string v1, "fileNameUnpacked"

    .line 782
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 784
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilename(Ljava/lang/String;)V

    :cond_3
    const-string v1, "downloadUrl"

    .line 786
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 788
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrl(Ljava/lang/String;)V

    :cond_4
    const-string v1, "downloadFileSize"

    .line 790
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_5

    .line 792
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSize(J)V

    :cond_5
    const-string v1, "languageOne"

    .line 794
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 796
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageOne(Ljava/lang/String;)V

    :cond_6
    const-string v1, "languageTwo"

    .line 798
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_7

    .line 800
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageTwo(Ljava/lang/String;)V

    :cond_7
    const-string v1, "lastModified"

    .line 802
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 804
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLastModified(J)V

    :cond_8
    const-string v1, "isLocal"

    .line 806
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_9

    .line 808
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    :cond_9
    const-string v1, "isUpdateAvailable"

    .line 810
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_a

    .line 812
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setUpdateAvailable(Z)V

    :cond_a
    const-string/jumbo v1, "shouldShowUpdateDialog"

    .line 814
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_b

    .line 816
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setShouldShowUpdateDialog(Z)V

    :cond_b
    const-string v1, "checksum_update"

    .line 818
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_c

    .line 820
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksumUpdate(Ljava/lang/String;)V

    :cond_c
    const-string v1, "fileNameUnpacked_update"

    .line 822
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_d

    .line 824
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilenameUpdate(Ljava/lang/String;)V

    :cond_d
    const-string v1, "downloadUrl_update"

    .line 826
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_e

    .line 828
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrlUpdate(Ljava/lang/String;)V

    :cond_e
    const-string v1, "downloadFileSize_update"

    .line 830
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_f

    .line 832
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSizeUpdate(J)V

    :cond_f
    const-string v1, "lastModified_update"

    .line 834
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_10

    .line 836
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLastModifiedUpdate(J)V

    :cond_10
    return-object v0

    .line 767
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static dictionaryInfosFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 849
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 850
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 852
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->dictionaryInfoFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v1

    .line 853
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 855
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 857
    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static documentSettingsPdfFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;
    .locals 5

    if-eqz p0, :cond_3

    .line 1333
    new-instance v0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;-><init>()V

    .line 1334
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "_id"

    .line 1335
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1337
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "fkeyDeliverable"

    .line 1339
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 1341
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setfKeyDeliverable(J)V

    :cond_1
    const-string v1, "lastZoomFactor"

    .line 1343
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 1345
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setLastZoomFactor(F)V

    :cond_2
    return-object v0

    .line 1331
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static dogearsListFrom(Landroid/content/Context;Landroid/database/Cursor;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 871
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_4

    const-string v2, "_id"

    .line 873
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string v3, "fkeyDeliverable"

    .line 874
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "position"

    .line 875
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "name"

    .line 876
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "modified"

    .line 877
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "dirty"

    .line 878
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "revision"

    .line 879
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "id"

    .line 880
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    const-string v10, "deleted"

    .line 881
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    const-string v11, "deliverableId"

    .line 882
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    const-string/jumbo v12, "uuid"

    .line 883
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 885
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 886
    :goto_0
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v13

    if-nez v13, :cond_4

    .line 887
    new-instance v13, Lde/telekom/epub/business/beans/BeanDogear;

    invoke-direct {v13}, Lde/telekom/epub/business/beans/BeanDogear;-><init>()V

    .line 888
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Lde/telekom/epub/business/beans/BeanDogear;->setPrimaryKey(J)V

    .line 889
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Lde/telekom/epub/business/beans/BeanDogear;->setDeliverablePrimaryKey(J)V

    .line 890
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setPosition(Ljava/lang/String;)V

    .line 891
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Lde/telekom/epub/business/beans/BeanDogear;->setModified(J)V

    .line 892
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_0

    const/4 v14, 0x1

    goto :goto_1

    :cond_0
    const/4 v14, 0x0

    :goto_1
    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setDirty(Z)V

    .line 893
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    if-ne v14, v15, :cond_1

    goto :goto_2

    :cond_1
    const/4 v15, 0x0

    :goto_2
    invoke-virtual {v13, v15}, Lde/telekom/epub/business/beans/BeanDogear;->setDeleted(Z)V

    .line 894
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Lde/telekom/epub/business/beans/BeanDogear;->setId(J)V

    .line 895
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setRevision(Ljava/lang/String;)V

    .line 896
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setDeliverableId(Ljava/lang/String;)V

    .line 897
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setUuid(Ljava/lang/String;)V

    .line 898
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_3

    const-string v15, ""

    .line 899
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_3

    const-string v15, "null"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    goto :goto_3

    :cond_2
    move-object/from16 v15, p0

    goto :goto_4

    :cond_3
    :goto_3
    const v14, 0x7f0e0402

    move-object/from16 v15, p0

    .line 901
    invoke-virtual {v15, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 903
    :goto_4
    invoke-virtual {v13, v14}, Lde/telekom/epub/business/beans/BeanDogear;->setName(Ljava/lang/String;)V

    .line 904
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 905
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->moveToNext()Z

    goto/16 :goto_0

    :cond_4
    return-object v1
.end method

.method public static edataDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 913
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 915
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 917
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    const-string v2, "aliasOfflineEdataPrimaryKey"

    .line 919
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 921
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setOfflineEdataPrimaryKey(J)V

    :cond_1
    const-string v2, "contentRemovalDate"

    .line 923
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_2

    .line 925
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentRemovalDate(J)V

    :cond_2
    const-string v2, "externalContentPath"

    .line 927
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_3

    .line 929
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    :cond_3
    const-string v2, "aliasRemovedContentPrimaryKey"

    .line 931
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_4

    .line 933
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setRemovedContentId(J)V

    .line 935
    :cond_4
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 936
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_5
    return-object v0
.end method

.method private static getAllSkotiChapterForStableBookId(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;"
        }
    .end annotation

    .line 571
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    move-result-object v0

    .line 572
    invoke-interface {v0, p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;->getAllChaptersForSkotiBook(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getLitesFont(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 3

    .line 577
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>()V

    const-string v1, "lites_font_type"

    .line 578
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 580
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontType(Ljava/lang/String;)V

    :cond_0
    const-string v1, "lites_font_size"

    .line 582
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 584
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontSize(F)V

    :cond_1
    const-string v1, "lites_line_height"

    .line 586
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 588
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setLineHeight(F)V

    :cond_2
    const-string v1, "lites_column_gap"

    .line 590
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 592
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setColumnGap(I)V

    :cond_3
    const-string v1, "lites_text_align"

    .line 594
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 596
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setTextAlign(Ljava/lang/String;)V

    :cond_4
    const-string v1, "lites_font_weight"

    .line 598
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_5

    .line 600
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontWeight(I)V

    :cond_5
    const-string v1, "lites_letter_space"

    .line 602
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 604
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setLetterSpace(I)V

    :cond_6
    const-string v1, "lites_word_space"

    .line 606
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_7

    .line 608
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setWordSpace(I)V

    :cond_7
    const-string v1, "lites_page_margin"

    .line 610
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 612
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setPageMargin(I)V

    :cond_8
    const-string v1, "lites_orientation"

    .line 614
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_9

    .line 616
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setOrientation(I)V

    .line 618
    :cond_9
    invoke-virtual {p0, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLitesViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-object p0
.end method

.method public static handshakeResellerFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanHandshakeReseller;
    .locals 5

    if-eqz p0, :cond_5

    .line 946
    new-instance v0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;-><init>()V

    const-string v1, "_id"

    .line 947
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 949
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "resellerDisplayName"

    .line 951
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 953
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setName(Ljava/lang/String;)V

    :cond_1
    const-string v1, "resellerId"

    .line 955
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 957
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setId(I)V

    :cond_2
    const-string v1, "isConnected"

    .line 959
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 961
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setConnected(Z)V

    :cond_3
    const-string v1, "logoUrl"

    .line 963
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 965
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->setLogoUrl(Ljava/lang/String;)V

    :cond_4
    return-object v0

    .line 944
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static handshakeResellersFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanHandshakeReseller;",
            ">;"
        }
    .end annotation

    .line 972
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 973
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 975
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->handshakeResellerFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanHandshakeReseller;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 976
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method public static intToBoolean(I)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static offlineEdataFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanOfflineEdata;
    .locals 5

    if-eqz p0, :cond_2

    const/4 v0, 0x0

    .line 998
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 999
    new-instance v0, Lde/telekom/epub/business/beans/BeanOfflineEdata;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanOfflineEdata;-><init>()V

    const-string v1, "_id"

    .line 1000
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1002
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanOfflineEdata;->setPkOfflineEdta(J)V

    :cond_0
    const-string v1, "fkeyDeliverable"

    .line 1004
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 1006
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanOfflineEdata;->setFkDeliverable(J)V

    .line 1009
    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 995
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static pageDimensionsMapFrom(Landroid/database/Cursor;)Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Double;",
            "Lde/telekom/epub/dom/PageDimension;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 1017
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1018
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    .line 1019
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    const-string v0, "pageNumber"

    .line 1020
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    const-string/jumbo v2, "width"

    .line 1021
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string v3, "height"

    .line 1022
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1025
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1026
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    .line 1027
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v8

    .line 1028
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v10

    .line 1029
    new-instance v12, Lde/telekom/epub/dom/PageDimension;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lde/telekom/epub/dom/PageDimension;-><init>(DDD)V

    invoke-virtual {v1, v4, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1030
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    return-object v1
.end method

.method public static pendingDeliverableDeletionsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;",
            ">;"
        }
    .end annotation

    .line 1039
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1040
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "_id"

    .line 1041
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const-string v2, "deliverableId"

    .line 1042
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string/jumbo v3, "transactionId"

    .line 1043
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string/jumbo v4, "uuid"

    .line 1044
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "retryCounter"

    .line 1045
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "lastDeletionAttemptTimestamp"

    .line 1047
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 1049
    :cond_0
    new-instance v7, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;

    invoke-direct {v7}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;-><init>()V

    const/4 v8, -0x1

    if-eq v1, v8, :cond_1

    .line 1051
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setPrimaryKey(J)V

    :cond_1
    if-eq v2, v8, :cond_2

    .line 1054
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setDeliverableId(Ljava/lang/String;)V

    :cond_2
    if-eq v3, v8, :cond_3

    .line 1057
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setTransactionId(Ljava/lang/String;)V

    :cond_3
    if-eq v4, v8, :cond_4

    .line 1060
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setUuid(Ljava/lang/String;)V

    :cond_4
    if-eq v5, v8, :cond_5

    .line 1063
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-virtual {v7, v9}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setRetryCounter(I)V

    :cond_5
    if-eq v6, v8, :cond_6

    .line 1067
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v8, v8

    .line 1066
    invoke-virtual {v7, v8, v9}, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->setLastUploadAttemptTimestamp(J)V

    .line 1069
    :cond_6
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1070
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-nez v7, :cond_0

    :cond_7
    return-object v0
.end method

.method public static publishingFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanPublishing;
    .locals 5

    .line 1083
    new-instance v0, Lde/telekom/epub/business/beans/BeanPublishing;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanPublishing;-><init>()V

    const-string v1, "_id"

    .line 1085
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1087
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/business/beans/BeanPublishing;->setPrimaryKey(J)V

    :cond_0
    const-string v1, "publishingId"

    .line 1090
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    .line 1092
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanPublishing;->setPublishingId(Ljava/lang/String;)V

    :cond_1
    const-string/jumbo v1, "title"

    .line 1095
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 1097
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanPublishing;->setTitle(Ljava/lang/String;)V

    :cond_2
    const-string/jumbo v1, "type"

    .line 1100
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 1102
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 1103
    invoke-static {v1}, Lde/telekom/epub/business/types/PublishingType;->fromInt(I)Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanPublishing;->setType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_3
    const-string v1, "scaledCoverUrl"

    .line 1106
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 1108
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanPublishing;->setScaledcoverUrl(Ljava/lang/String;)V

    :cond_4
    const-string v1, "frontCoverUrl"

    .line 1111
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_5

    .line 1113
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanPublishing;->setFrontcoverUrl(Ljava/lang/String;)V

    :cond_5
    const-string v1, "publisher"

    .line 1116
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_6

    .line 1118
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanPublishing;->setPublisher(Ljava/lang/String;)V

    :cond_6
    return-object v0
.end method

.method public static publishingsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanPublishing;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 1134
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1136
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1137
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->publishingFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v1

    .line 1138
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1139
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 1141
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 1131
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static recommendationsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_9

    .line 1155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1156
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "_id"

    .line 1157
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const-string v2, "publishingId"

    .line 1158
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const-string/jumbo v3, "title"

    .line 1159
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "author"

    .line 1160
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v5, "frontCoverUrl"

    .line 1161
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    const-string/jumbo v6, "shopUrl"

    .line 1162
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const-string/jumbo v7, "timestampLastBoshResponse"

    .line 1163
    invoke-interface {p0, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 1165
    :cond_0
    new-instance v8, Lde/telekom/epub/business/beans/BeanRecommendation;

    invoke-direct {v8}, Lde/telekom/epub/business/beans/BeanRecommendation;-><init>()V

    const/4 v9, -0x1

    if-eq v1, v9, :cond_1

    .line 1167
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-virtual {v8, v10, v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->setPrimaryKey(J)V

    :cond_1
    if-eq v2, v9, :cond_2

    .line 1170
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setPublishingId(Ljava/lang/String;)V

    :cond_2
    if-eq v3, v9, :cond_3

    .line 1173
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setTitle(Ljava/lang/String;)V

    :cond_3
    if-eq v4, v9, :cond_4

    .line 1176
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setAuthor(Ljava/lang/String;)V

    :cond_4
    if-eq v5, v9, :cond_5

    .line 1179
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setCoverUrl(Ljava/lang/String;)V

    :cond_5
    if-eq v6, v9, :cond_6

    .line 1182
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setRecoUrl(Ljava/lang/String;)V

    :cond_6
    if-eq v7, v9, :cond_7

    .line 1185
    invoke-interface {p0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Lde/telekom/epub/business/beans/BeanRecommendation;->setTimestampLastBoshResponse(J)V

    .line 1187
    :cond_7
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1188
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-nez v8, :cond_0

    .line 1190
    :cond_8
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 1153
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :goto_0
    throw p0

    :goto_1
    goto :goto_0
.end method

.method public static recommendationsFromBook(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_2

    .line 1204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1205
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "recosJson"

    .line 1206
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1209
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 1211
    :goto_0
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->parseRecosList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1213
    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 1202
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static searchResultFrom(Landroid/database/Cursor;[I)Lde/telekom/epub/business/beans/BeanSearchResult;
    .locals 4

    if-eqz p0, :cond_d

    .line 1222
    new-instance v0, Lde/telekom/epub/business/beans/BeanSearchResult;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanSearchResult;-><init>()V

    const/4 v1, 0x0

    .line 1223
    aget v2, p1, v1

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 1224
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanSearchResult;->setDeliverablePrimaryKey(J)V

    :cond_0
    const/4 v1, 0x1

    .line 1226
    aget v2, p1, v1

    if-eq v2, v3, :cond_1

    .line 1227
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setDeliverableId(Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x2

    .line 1229
    aget v2, p1, v1

    if-eq v2, v3, :cond_2

    .line 1230
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setFrontCoverImageUrl(Ljava/lang/String;)V

    :cond_2
    const/4 v1, 0x3

    .line 1232
    aget v2, p1, v1

    if-eq v2, v3, :cond_3

    .line 1233
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setScaledCoverImageUrl(Ljava/lang/String;)V

    :cond_3
    const/4 v1, 0x4

    .line 1235
    aget v2, p1, v1

    if-eq v2, v3, :cond_5

    .line 1236
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "null"

    .line 1237
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x0

    .line 1238
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setTitle(Ljava/lang/String;)V

    goto :goto_0

    .line 1240
    :cond_4
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setTitle(Ljava/lang/String;)V

    :cond_5
    :goto_0
    const/4 v1, 0x5

    .line 1243
    aget v2, p1, v1

    if-eq v2, v3, :cond_6

    .line 1244
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1245
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setAuthorName(Ljava/lang/String;)V

    :cond_6
    const/4 v1, 0x6

    .line 1247
    aget v2, p1, v1

    if-eq v2, v3, :cond_7

    .line 1248
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1249
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setAuthorFirstName(Ljava/lang/String;)V

    :cond_7
    const/4 v1, 0x7

    .line 1251
    aget v2, p1, v1

    if-eq v2, v3, :cond_8

    .line 1252
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1253
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setAuthorLastName(Ljava/lang/String;)V

    :cond_8
    const/16 v1, 0x8

    .line 1255
    aget v2, p1, v1

    if-eq v2, v3, :cond_9

    .line 1256
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/types/PublishingType;->fromInt(I)Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    :cond_9
    const/16 v1, 0x9

    .line 1258
    aget v2, p1, v1

    if-eq v2, v3, :cond_a

    .line 1259
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setType(I)V

    :cond_a
    const/16 v1, 0xa

    .line 1261
    aget v2, p1, v1

    if-eq v2, v3, :cond_b

    .line 1262
    aget v1, p1, v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanSearchResult;->setContentPath(Ljava/lang/String;)V

    :cond_b
    const/16 v1, 0xb

    .line 1264
    aget v2, p1, v1

    if-eq v2, v3, :cond_c

    .line 1265
    aget p1, p1, v1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->intToBoolean(I)Z

    move-result p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanSearchResult;->setFinishedReading(Z)V

    :cond_c
    return-object v0

    .line 1220
    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static searchResultsFrom(Landroid/database/Cursor;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;"
        }
    .end annotation

    .line 1272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1273
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1274
    invoke-static {p0}, Lde/telekom/epub/business/service/HelperCursorToBean;->createColumnIndizes(Landroid/database/Cursor;)[I

    move-result-object v1

    .line 1275
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1277
    :cond_0
    invoke-static {p0, v1}, Lde/telekom/epub/business/service/HelperCursorToBean;->searchResultFrom(Landroid/database/Cursor;[I)Lde/telekom/epub/business/beans/BeanSearchResult;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1278
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    :cond_1
    return-object v0
.end method

.method private static unserialize([B)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1286
    new-instance v0, Ljava/io/ObjectInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1287
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p0

    .line 1288
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->close()V

    return-object p0
.end method
