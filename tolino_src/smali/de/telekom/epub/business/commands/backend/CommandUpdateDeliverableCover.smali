.class public Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;
.super Ljava/lang/Object;
.source "CommandUpdateDeliverableCover.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# instance fields
.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private newCover:Landroid/graphics/Bitmap;

.field private newCoverPath:Ljava/lang/String;

.field private updateOnServer:Z

.field private uploadPendingCovers:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/graphics/Bitmap;Z)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 41
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCover:Landroid/graphics/Bitmap;

    .line 42
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Z)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 53
    iput-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCoverPath:Ljava/lang/String;

    .line 54
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->uploadPendingCovers:Z

    return-void
.end method

.method private copyOriginCoverImageToStorage(Ljava/io/File;Ljava/lang/String;)Z
    .locals 1

    .line 72
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 74
    :try_start_0
    invoke-static {p1, v0}, Lde/telekom/epub/utils/Utils;->copy(Ljava/io/File;Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 77
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method private deleteOldCover()Ljava/lang/String;
    .locals 3

    .line 85
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 90
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 92
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    if-nez v0, :cond_1

    move-object v0, v1

    :cond_1
    return-object v0
.end method

.method private deletePreviousCover(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 103
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private renderAndUpdateFromImagePath()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 138
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCoverPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 139
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    .line 140
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://nerz.clone.sda.t-online.de/cdp/fakeurl"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 141
    invoke-static {v2}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 143
    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->renderCoverFromExternalFile(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-direct {p0, v0, v3}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->copyOriginCoverImageToStorage(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 144
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    invoke-direct {p0, v2, v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeLocalChangesToDb(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deletePreviousCover(Ljava/lang/String;)V

    .line 146
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    if-eqz v0, :cond_1

    .line 147
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeChangesToServer(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object v0

    .line 148
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeFinalChangesToDb(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/http/ServerResponse;)V

    :cond_1
    return-void
.end method

.method private renderCoverFromExternalFile(Ljava/lang/String;)Z
    .locals 4

    .line 156
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "renderCoverFromExternalFile("

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 161
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    :try_start_1
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCoverPath:Ljava/lang/String;

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xc8

    invoke-virtual {p1, v0, v3, v3, v2}, Lde/telekom/epub/persistence/BitmapManager;->readBitmapFromFile(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 164
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p1, v0, v2, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 165
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 166
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x1

    .line 173
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 175
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 169
    :goto_0
    :try_start_3
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_0

    .line 173
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 175
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    const/4 p1, 0x0

    :goto_2
    return p1

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_1

    .line 173
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 175
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 178
    :cond_1
    :goto_3
    throw p1
.end method

.method private updateFromBitmap()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 191
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deleteOldCover()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://nerz.clone.sda.t-online.de/cdp/fakeurl"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 196
    :cond_0
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeBitmapToFS(Ljava/lang/String;)V

    .line 197
    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeLocalChangesToDb(Ljava/lang/String;Z)Z

    .line 198
    iget-boolean v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateOnServer:Z

    if-eqz v1, :cond_1

    .line 199
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeChangesToServer(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeFinalChangesToDb(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/http/ServerResponse;)V

    :cond_1
    return-void
.end method

.method private uploadPendingCovers()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 206
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectCoversThatNeedSync()Landroid/database/Cursor;

    move-result-object v0

    .line 207
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 208
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 209
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 210
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v2

    if-nez v2, :cond_0

    .line 211
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v2

    .line 212
    invoke-direct {p0, v1, v2}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeChangesToServer(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object v2

    .line 213
    invoke-direct {p0, v1, v2}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->writeFinalChangesToDb(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/http/ServerResponse;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeBitmapToFS(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-static {p1}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 221
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCover:Landroid/graphics/Bitmap;

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x50

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 222
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 223
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method private writeChangesToServer(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 229
    :try_start_0
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 230
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;

    invoke-static {p2}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;-><init>(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 232
    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/http/ServerResponse;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private writeFinalChangesToDb(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/http/ServerResponse;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 240
    invoke-virtual {p2}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result p2

    const/16 v0, 0xc8

    if-ne p2, v0, :cond_0

    .line 241
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 242
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x0

    .line 243
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "coverNeedsSync"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 244
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    :cond_0
    return-void
.end method

.method private writeLocalChangesToDb(Ljava/lang/String;Z)Z
    .locals 5

    .line 250
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 251
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "scaledCoverUrl"

    .line 252
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "frontCoverUrl"

    .line 253
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 254
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "defaultCover"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    .line 256
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v3, "coverNeedsSync"

    invoke-virtual {v1, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 258
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p2

    if-lez p2, :cond_1

    const/4 p1, 0x1

    :cond_1
    return p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCoverPath:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCover:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 116
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->updateFromBitmap()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 118
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 120
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCoverPath:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->newCover:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 121
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->renderAndUpdateFromImagePath()V

    goto :goto_0

    .line 122
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->uploadPendingCovers:Z

    if-eqz v0, :cond_2

    .line 123
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;->uploadPendingCovers()V

    :cond_2
    :goto_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 133
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandUpdateDeliverableCover;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
