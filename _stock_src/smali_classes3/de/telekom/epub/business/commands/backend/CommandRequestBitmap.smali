.class public Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;
.super Ljava/lang/Object;
.source "CommandRequestBitmap.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private config:Landroid/graphics/Bitmap$Config;

.field private height:I

.field private final loadAfterStore:Z

.field private final url:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 24
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->height:I

    .line 25
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->width:I

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->config:Landroid/graphics/Bitmap$Config;

    .line 35
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    .line 36
    iput p2, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->width:I

    .line 37
    iput p3, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->height:I

    .line 38
    iput-object p4, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->config:Landroid/graphics/Bitmap$Config;

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->loadAfterStore:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 24
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->height:I

    .line 25
    iput v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->width:I

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->config:Landroid/graphics/Bitmap$Config;

    .line 30
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    .line 31
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->loadAfterStore:Z

    return-void
.end method

.method private loadBitmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 93
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/BitmapManager;->hasBitmap(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 95
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Lde/telekom/epub/business/http/ProxyConnector;->downloadBitmap(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-static {p3, p2}, Lde/telekom/epub/utils/Utils;->renameFile(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".temp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 64
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    invoke-direct {p0, v3, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->loadBitmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 66
    invoke-static {v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 67
    new-instance v3, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v3}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 68
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 69
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    invoke-direct {p0, v3, v0, v2}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->loadBitmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    :goto_0
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->loadAfterStore:Z

    if-nez v0, :cond_1

    return-object v1

    .line 76
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->getDownloadedBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "url is null or isAppCompletelyInitialized is false -> abort bitmap download"

    .line 57
    invoke-static {v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 21
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->executeCommand()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadedBitmap()Landroid/graphics/Bitmap;
    .locals 7

    .line 81
    :try_start_0
    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->width:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->height:I

    if-ne v0, v1, :cond_0

    .line 82
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 84
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->url:Ljava/lang/String;

    iget v3, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->width:I

    iget v4, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->height:I

    iget-object v5, p0, Lde/telekom/epub/business/commands/backend/CommandRequestBitmap;->config:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
