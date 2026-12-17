.class public Lde/telekom/epub/business/service/HelperBeanToContentValues;
.super Ljava/lang/Object;
.source "HelperBeanToContentValues.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static booleanToInt(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanAuthor;)Landroid/content/ContentValues;
    .locals 3

    if-eqz p0, :cond_1

    .line 59
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 60
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getFirstName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "firstName"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getLastName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "lastName"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string/jumbo v1, "sortableName"

    .line 65
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0

    .line 57
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter author is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)Landroid/content/ContentValues;
    .locals 3

    if-eqz p0, :cond_0

    .line 351
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 354
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 355
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "url"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getCreationDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "createDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 358
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getLastUsageDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v1, "lastUsageDate"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-object v0

    .line 352
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter bookmark is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanCollectionDeliverable;)Landroid/content/ContentValues;
    .locals 6

    if-eqz p0, :cond_3

    .line 95
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 96
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 99
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyCollection()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyCollectionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 100
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getfKeyDeliverable()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyDeliverableId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 101
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "modified"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 102
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getRevision()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 103
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getRevision()Ljava/lang/String;

    move-result-object v1

    const-string v2, "revision"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getServerId()J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2

    .line 106
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->getServerId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 108
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDeleted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isDeleted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 109
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDirty()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const-string v1, "isDirty"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-object v0

    .line 93
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter collection is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanCollections;)Landroid/content/ContentValues;
    .locals 7

    if-eqz p0, :cond_3

    .line 122
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 123
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 124
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 126
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "collectionName"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getLastModified()J

    move-result-wide v1

    const-string v5, "lastModified"

    cmp-long v6, v1, v3

    if-lez v6, :cond_1

    .line 128
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getLastModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_0

    .line 130
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 132
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCategory()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 133
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCategory()Ljava/lang/String;

    move-result-object v1

    const-string v2, "category"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->isIntentionalEmpty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isIntentionalEmpty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 136
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isDeleted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 137
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getAsterixId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "asterixId"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v0

    .line 120
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter collection is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;
    .locals 8

    if-eqz p0, :cond_9

    .line 146
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 147
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 148
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 150
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "deliverableId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "contentFormat"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 153
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bookmarkPosition"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastReadingDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 155
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPurchaseDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "purchaseDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 156
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "publishingDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 157
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isContentEncrypted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 158
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isContentKoboEncrypted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 159
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "scaledCoverUrl"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "frontCoverUrl"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "contentPath"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentSourceTypesRaw()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "contentSourceTypes"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 163
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v1

    const-string v2, "abstract"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyPublishing"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 165
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontSize()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 166
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "fontSize"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 168
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 169
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "fontType"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 172
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v3, "fontLineheight"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 174
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 175
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "textAlignType"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFrameSize()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 178
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFrameSize()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FrameSizeType;->toDp()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v3, "textFrameSize"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 180
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "pageCount"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 181
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "currentPage"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 182
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden()Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "hidden"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 183
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastScreenOrientation()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "screenOrientation"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 184
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentChecksum()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 185
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentChecksum()Ljava/lang/String;

    move-result-object v1

    const-string v3, "contentChecksum"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "defaultCover"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 188
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isCoverNeedsSync()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "coverNeedsSync"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 189
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCoverLastModified()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_7

    .line 190
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCoverLastModified()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v4, "coverLastModified"

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 192
    :cond_7
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getShowEpub3Warning()I

    move-result v1

    if-eq v1, v2, :cond_8

    .line 193
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getShowEpub3Warning()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "showEpub3Warning"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 195
    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 196
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "loanId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "loanExpirationDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 198
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkRevision()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bookmarkRevision"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "bookmarkId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 200
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "progress"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 201
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "bookmark_dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 202
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getConfigRenderingEngine()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "configRenderingEngine"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 203
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "hasAdobeDrm"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 204
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAsterixContent"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 205
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "is_skoti_content"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 206
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "skoti_stable_book_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiOpenUntilTime()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "skoti_open_until"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiReasonOpenUntilKey()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "skoti_reason_open_until"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiOfflineDurationDays()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "skoti_offline_duration_days"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 210
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFlaggedFamilyShareable()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFamilyShareable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 211
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelationString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "familyShareRelation"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 144
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter deliverable is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)Landroid/content/ContentValues;
    .locals 10

    if-eqz p0, :cond_7

    .line 220
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getSelectedDictionary()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getSelectedWordbook()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 222
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 223
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-nez v4, :cond_3

    if-eqz v2, :cond_2

    goto :goto_2

    .line 226
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter dicitonaryConfiguration has to contain either a dictionary or a wordbook file path"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 229
    :cond_3
    :goto_2
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 230
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getPrimaryKey()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v9, v5, v7

    if-eqz v9, :cond_4

    .line 232
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "_id"

    invoke-virtual {v3, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 235
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getFkeyDeliverable()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "fkeyDeliverableId"

    invoke-virtual {v3, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    if-eqz v4, :cond_5

    const-string v4, "selectedDictionary"

    .line 237
    invoke-virtual {v3, v4, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped()Z

    move-result p0

    invoke-static {p0}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result p0

    .line 239
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "isSelectedDictionarySwapped"

    invoke-virtual {v3, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_5
    if-eqz v2, :cond_6

    const-string p0, "selectedWordbook"

    .line 242
    invoke-virtual {v3, p0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-object v3

    .line 218
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter dicitonaryConfiguration is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Landroid/content/ContentValues;
    .locals 6

    if-eqz p0, :cond_1

    .line 252
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 253
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 254
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 256
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDictionaryId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "dictionaryId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 257
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "downloadUrl"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksum()Ljava/lang/String;

    move-result-object v1

    const-string v2, "checksum"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fileNameUnpacked"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "downloadFileSize"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 261
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v1

    const-string v2, "languageOne"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v1

    const-string v2, "languageTwo"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastModified"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 264
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isLocal"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 265
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isUpdateAvailable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 267
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isShouldShowUpdateDialog()Z

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "shouldShowUpdateDialog"

    .line 266
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 268
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrlUpdate()Ljava/lang/String;

    move-result-object v1

    const-string v2, "downloadUrl_update"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksumUpdate()Ljava/lang/String;

    move-result-object v1

    const-string v2, "checksum_update"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilenameUpdate()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fileNameUnpacked_update"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSizeUpdate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "downloadFileSize_update"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 272
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModifiedUpdate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v1, "lastModified_update"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-object v0

    .line 250
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter dictionaryInfo is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;)Landroid/content/ContentValues;
    .locals 3

    if-eqz p0, :cond_0

    .line 367
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 368
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->getfKeyDeliverable()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyDeliverable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 369
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->getLastZoomFactor()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-string v1, "lastZoomFactor"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    return-object v0

    .line 365
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter documentsSettingsPdf is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesFor(Lde/telekom/epub/business/beans/BeanRecommendation;)Landroid/content/ContentValues;
    .locals 6

    if-eqz p0, :cond_1

    .line 78
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 79
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 80
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 82
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getPublishingId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "publishingId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getAuthor()Ljava/lang/String;

    move-result-object v1

    const-string v2, "author"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "frontCoverUrl"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getRecoUrl()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "shopUrl"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTimestampLastBoshResponse()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string/jumbo v1, "timestampLastBoshResponse"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-object v0

    .line 76
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter recommendation is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static contentValuesForDogear(Lde/telekom/epub/business/beans/BeanDogear;)Landroid/content/ContentValues;
    .locals 6

    .line 321
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 322
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 323
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 325
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getDeliverablePrimaryKey()J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1

    .line 326
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getDeliverablePrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyDeliverable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 328
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v1

    const-string v2, "position"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "modified"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 331
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->isDirty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 332
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getRevision()Ljava/lang/String;

    move-result-object v1

    const-string v2, "revision"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 334
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "deleted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 335
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "deliverableId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDogear;->getUuid()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v1, "uuid"

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static createContentValuesForBeanComment(Lde/telekom/epub/business/beans/BeanComment;)Landroid/content/ContentValues;
    .locals 6

    if-eqz p0, :cond_5

    .line 286
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 287
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "deliverableId"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getUuid()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "uuid"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getDeliverablePrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyDeliverable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 290
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 292
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 294
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getDocumentPosition()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rmsdkPosition"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v1

    const-string v2, "endPosition"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getLastEdited()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastEdited"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 297
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getMarkedBookText()Ljava/lang/String;

    move-result-object v1

    const-string v2, "markedBookText"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getRevision()Ljava/lang/String;

    move-result-object v1

    const-string v2, "revision"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->isDirty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 300
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->isDeleted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "deleted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 301
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 303
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object v1

    .line 304
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerTitle()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 305
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_2

    .line 306
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 309
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " - "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    :goto_0
    move-object v1, p0

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    .line 312
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "markerComment"

    .line 313
    invoke-virtual {v0, p0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object v0

    .line 284
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter comment is not allowed to be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static serialize(Ljava/lang/Object;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 342
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 343
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 344
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 345
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->close()V

    .line 346
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method
