.class public Lde/telekom/epub/business/commands/backend/CommandDataRecovery;
.super Ljava/lang/Object;
.source "CommandDataRecovery.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;
    }
.end annotation


# static fields
.field public static final HTTP_COVER_FILE_NAME:Ljava/lang/String; = "cached_cover"

.field public static final HTTP_MIME_TYPE_OCTET_STREAM:Ljava/lang/String; = "application/octet-stream"

.field public static final HTTP_MULTIPART_NAME_CONTENT:Ljava/lang/String; = "content"

.field public static final HTTP_MULTIPART_NAME_COVER:Ljava/lang/String; = "cover"

.field public static final HTTP_STAT_OK:I = 0xc8

.field private static final JSON_CONTENT:Ljava/lang/String; = "content"

.field private static final JSON_DELIVERABLE_ID:Ljava/lang/String; = "deliverableId"

.field private static final JSON_PAGE:Ljava/lang/String; = "page"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final STATUS_NA:I = -0x1

.field private static markKeyMissing:Ljava/lang/String;


# instance fields
.field private listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v0, "M"

    .line 44
    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->markKeyMissing:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;

    return-void
.end method

.method public static calcCoverSizeBytes(Landroid/graphics/Bitmap;)I
    .locals 1

    .line 336
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    mul-int v0, v0, p0

    return v0
.end method

.method private checkDataRecoveryFinishedSuccessfully(Ljava/util/List;II)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    const/16 v0, 0xc8

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v0, :cond_0

    if-nez p3, :cond_0

    .line 148
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-nez p3, :cond_0

    .line 149
    sget-object p3, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v3, "### DATA Recovery - Fully Finished - Server returned \'empty list\' ###"

    invoke-static {p3, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 153
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 154
    invoke-direct {p0, v5, v1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isAlreadyProcessed(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-direct {p0, v5, v2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isAlreadyProcessed(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    if-ne p2, v0, :cond_4

    if-lez v4, :cond_4

    .line 158
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne v4, p1, :cond_4

    .line 159
    sget-object p1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string p2, "### DATA Recovery - Fully Finished - All the pages returned from server (different http calls), where processed ###"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 162
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDataRecoverySuccessfullyCompleted(Z)V

    .line 164
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDataRecoveryUploadedList()Ljava/lang/String;

    move-result-object p1

    .line 165
    sget-object p2, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v1

    const-string p1, "### DATA Recovery - processed deliverables: [%s] ###"

    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private checkUploadMarkDeliverable(Ljava/lang/String;Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 169
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->findDeliverable(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    const-string v0, "### deliverableId: "

    if-eqz p2, :cond_1

    .line 172
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isValidFile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 173
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v2, "### UPLOADING... ###"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 175
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isAlreadyProcessed(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    .line 176
    invoke-direct {p0, p2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->performUploadContent(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result p2

    .line 177
    invoke-direct {p0, p1, v1, p2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->storeProcessedDeliverable(Ljava/lang/String;ZI)V

    goto :goto_1

    .line 180
    :cond_0
    sget-object p2, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", already UPLOADED ###"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 184
    :cond_1
    sget-object p2, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v1, "### MARKING AS UNRECOVERABLE... ###"

    invoke-static {p2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 185
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isAlreadyProcessed(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    .line 186
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->performMarkUnrecoverableContent(Ljava/lang/String;)I

    move-result v0

    .line 187
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->storeProcessedDeliverable(Ljava/lang/String;ZI)V

    move p2, v0

    goto :goto_1

    .line 190
    :cond_2
    sget-object p2, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", already MARKED ###"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 p2, -0x1

    :goto_1
    return p2
.end method

.method private findDeliverable(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)",
            "Lde/telekom/epub/business/beans/BeanDeliverable;"
        }
    .end annotation

    .line 243
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 244
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getCachedCover(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 331
    new-instance v0, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v0}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 332
    invoke-virtual {v0, p0}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private getCoverPath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 2

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 325
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result p1

    invoke-static {v1, p1}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 326
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object p1

    .line 327
    :goto_0
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isValidFile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p1

    :goto_1
    return-object v0
.end method

.method private getLocalOnlyContent()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 282
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v1, "=== Data recovery: LocalList of deliverable ==="

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 284
    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 285
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 286
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    invoke-direct {p0, v2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->logDeliverableInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private isAlreadyProcessed(Ljava/lang/String;Z)Z
    .locals 5

    .line 254
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDataRecoveryUploadedList()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    .line 255
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    goto :goto_0

    .line 258
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    sget-object p1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->markKeyMissing:Ljava/lang/String;

    aput-object p1, v3, v1

    const-string p1, "%s:%s"

    invoke-static {p2, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 259
    :goto_0
    array-length p2, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p2, :cond_2

    aget-object v4, v0, v3

    .line 260
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method public static isValidFile(Ljava/lang/String;)Z
    .locals 4

    if-eqz p0, :cond_0

    .line 340
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 341
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private logCoverInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 7

    .line 307
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->getCoverPath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object p1

    .line 308
    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isValidFile(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    .line 309
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v2

    aput-object p1, v3, v1

    const-string p1, "# cover [%d Bytes]: %s"

    invoke-static {v4, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 312
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->getCachedCover(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 314
    sget-object v4, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->calcCoverSizeBytes(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v2

    aput-object p1, v3, v1

    const-string p1, "# cover-(cached) [%d Bytes]: %s"

    invoke-static {v5, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 317
    :cond_1
    sget-object p1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v0, "# cover: NOT Found!"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private logDeliverableInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    return-void
.end method

.method private performMarkUnrecoverableContent(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 221
    invoke-static {v0, v0}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderRecoveryContent(ZZ)Ljava/util/List;

    move-result-object v1

    .line 222
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDataRecoveryMarkURLFormatted()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    .line 223
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v0, v3

    .line 224
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    .line 230
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lde/telekom/epub/business/http/ProxyConnector;->post(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result v0

    .line 232
    invoke-virtual {p1}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 234
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    :goto_0
    return v0
.end method

.method private performUploadContent(Lde/telekom/epub/business/beans/BeanDeliverable;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 198
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->getCoverPath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    .line 199
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    .line 200
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    .line 202
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDataRecoveryUploadURLFormatted()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    .line 203
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    .line 204
    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-static {v3, v3}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderRecoveryContent(ZZ)Ljava/util/List;

    move-result-object v2

    .line 211
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v3

    invoke-virtual {v3, p1, v2, v0, v1}, Lde/telekom/epub/business/http/ProxyConnector;->postLostContent(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    .line 212
    invoke-virtual {p1}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result p1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method private startDataRecoveryOperations()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 76
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDataRecoveryLostURLFormatted()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 78
    invoke-static {v3, v3}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderRecoveryContent(ZZ)Ljava/util/List;

    move-result-object v4

    .line 79
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, -0x1

    const/4 v7, 0x0

    const-string v0, ""

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, -0x1

    :goto_0
    const/16 v12, 0xc8

    if-eqz v8, :cond_3

    new-array v0, v3, [Ljava/lang/Object;

    add-int/lit8 v11, v9, 0x1

    .line 88
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v0, v7

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v9

    invoke-virtual {v9, v0, v4}, Lde/telekom/epub/business/http/ProxyConnector;->get(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result v9

    .line 91
    invoke-virtual {v0}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object v13

    if-eq v9, v12, :cond_0

    move v11, v9

    move-object v0, v13

    goto :goto_3

    .line 97
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v12, "page"

    .line 98
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v12, "content"

    .line 99
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    const/4 v12, 0x0

    .line 103
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_2

    .line 104
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "deliverableId"

    .line 105
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 106
    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :catch_0
    move-exception v0

    .line 109
    sget-object v12, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-object v0, v13

    move/from16 v16, v11

    move v11, v9

    move/from16 v9, v16

    goto :goto_0

    :cond_3
    :goto_3
    if-eq v10, v6, :cond_6

    .line 114
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->getLocalOnlyContent()Ljava/util/List;

    move-result-object v2

    .line 115
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    .line 116
    iget-object v6, v1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;

    invoke-interface {v6, v4}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;->onCallStart(I)V

    .line 119
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_4

    .line 120
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 121
    invoke-direct {v1, v9, v2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->checkUploadMarkDeliverable(Ljava/lang/String;Ljava/util/List;)I

    move-result v9

    .line 122
    iget-object v13, v1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;

    add-int/2addr v8, v3

    invoke-interface {v13, v8, v4, v9}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;->onCallNext(III)V

    goto :goto_4

    .line 126
    :cond_4
    sget-object v2, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    const-string v4, "### DATA Recovery - Skipping for now :: local list of deliverables is empty! ###"

    invoke-static {v2, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_5
    invoke-direct {v1, v5, v11, v10}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->checkDataRecoveryFinishedSuccessfully(Ljava/util/List;II)V

    :cond_6
    if-eq v11, v12, :cond_7

    .line 134
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    aput-object v0, v4, v3

    const-string v0, "HTTP %d - %s"

    invoke-static {v2, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 135
    iget-object v2, v1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;

    new-instance v3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v3, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;->onCallFailed(Ljava/lang/Throwable;)V

    goto :goto_5

    .line 138
    :cond_7
    iget-object v0, v1, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->listener:Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;->onCallFinished()V

    :goto_5
    return-void
.end method

.method private storeProcessedDeliverable(Ljava/lang/String;ZI)V
    .locals 7

    .line 270
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDataRecoveryUploadedList()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz p2, :cond_0

    move-object v4, p1

    goto :goto_0

    .line 271
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    aput-object p1, v5, v2

    sget-object v6, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->markKeyMissing:Ljava/lang/String;

    aput-object v6, v5, v1

    const-string v6, "%s:%s"

    invoke-static {v4, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 273
    :goto_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isAlreadyProcessed(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0xc8

    if-ne p3, p1, :cond_2

    .line 274
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 276
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object v0, p2, v2

    aput-object v4, p2, v1

    const-string p3, "%s,%s"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 277
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDataRecoveryUploadedList(Ljava/lang/String;)V

    :cond_2
    return-void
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
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 67
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->startDataRecoveryOperations()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 69
    :catch_0
    new-instance v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 70
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 71
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->startDataRecoveryOperations()V

    :goto_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 349
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
