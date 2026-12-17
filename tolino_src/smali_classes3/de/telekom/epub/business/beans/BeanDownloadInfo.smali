.class public Lde/telekom/epub/business/beans/BeanDownloadInfo;
.super Ljava/lang/Object;
.source "BeanDownloadInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final DOWNLOAD_LOCATION_BOSH:Ljava/lang/String; = "bosh"

.field public static final DOWNLOAD_LOCATION_CDP:Ljava/lang/String; = "cdp"

.field public static final DOWNLOAD_LOCATION_EXTERN:Ljava/lang/String; = "extern"

.field public static final DOWNLOAD_LOCATION_UNDEFINED:Ljava/lang/String; = "undefined"

.field private static final serialVersionUID:J = -0x648bbd48dfbe390dL


# instance fields
.field private cf1:Ljava/lang/String;

.field private cf2:Ljava/lang/String;

.field private contentUrl:Ljava/lang/String;

.field private fKeyDeliverable:J

.field private location:Ljava/lang/String;

.field private primaryKey:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 31
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->fKeyDeliverable:J

    .line 32
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->primaryKey:J

    const-string v0, "undefined"

    .line 33
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->location:Ljava/lang/String;

    return-void
.end method

.method public static getDownloadInfoForDeliverable(J)Lde/telekom/epub/business/beans/BeanDownloadInfo;
    .locals 9

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    .line 142
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v5, p1

    .line 143
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/DbHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "downloadInfos"

    const/4 v3, 0x0

    const-string v4, "fkeyDeliverable=?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    .line 148
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    new-instance p1, Lde/telekom/epub/business/beans/BeanDownloadInfo;

    invoke-direct {p1}, Lde/telekom/epub/business/beans/BeanDownloadInfo;-><init>()V

    const-string v0, "cf1"

    .line 150
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 151
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->setCf1(Ljava/lang/String;)V

    const-string v0, "cf2"

    .line 152
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 153
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->setCf2(Ljava/lang/String;)V

    const-string v0, "fkeyDeliverable"

    .line 154
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 155
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->setFKeyDeliverables(J)V

    const-string v0, "_id"

    .line 156
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 157
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDownloadInfo;->setPrimaryKey(J)V

    .line 159
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1

    .line 145
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Parameter cursor is not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getCf1()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf1:Ljava/lang/String;

    return-object v0
.end method

.method public getCf2()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf2:Ljava/lang/String;

    return-object v0
.end method

.method public getContentUrl()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->contentUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getFKeyDeliverable()J
    .locals 2

    .line 61
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->fKeyDeliverable:J

    return-wide v0
.end method

.method public getLocation()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->location:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 71
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->primaryKey:J

    return-wide v0
.end method

.method public isValid(Lde/telekom/epub/business/types/DocumentType;)Z
    .locals 1

    .line 77
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, p1, :cond_0

    .line 78
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf1:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf2:Ljava/lang/String;

    goto :goto_0

    .line 81
    :cond_0
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_1

    .line 82
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf1:Ljava/lang/String;

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public setCf1(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf1:Ljava/lang/String;

    return-void
.end method

.method public setCf2(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->cf2:Ljava/lang/String;

    return-void
.end method

.method public setContentUrl(Ljava/lang/String;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->contentUrl:Ljava/lang/String;

    return-void
.end method

.method public setFKeyDeliverables(J)V
    .locals 0

    .line 119
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->fKeyDeliverable:J

    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "bosh"

    .line 124
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "cdp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "extern"

    .line 125
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "undefined"

    .line 128
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->location:Ljava/lang/String;

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 133
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDownloadInfo;->primaryKey:J

    return-void
.end method
