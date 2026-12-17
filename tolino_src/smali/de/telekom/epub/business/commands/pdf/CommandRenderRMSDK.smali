.class public Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;
.super Ljava/lang/Object;
.source "CommandRenderRMSDK.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BitmapType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "TBitmapType;>;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MATURITY_THRESHOLD:I = 0x3a98


# instance fields
.field private final bitmapClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TBitmapType;>;"
        }
    .end annotation
.end field

.field private final buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

.field private final creationTime:J

.field private final document:Lde/telekom/epub/dom/interfaces/Document;

.field private final renderer:Lde/telekom/epub/dom/interfaces/Renderer;

.field private final tile:Lde/telekom/epub/dom/Tile;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TBitmapType;>;",
            "Lde/telekom/epub/dom/interfaces/Renderer;",
            "Lde/telekom/epub/dom/interfaces/Document;",
            "Lde/telekom/epub/dom/Tile;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    .line 65
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CommandRenderRMSDK()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p2, :cond_1

    if-eqz p4, :cond_1

    .line 69
    iput-object p2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    .line 70
    iput-object p3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 71
    iput-object p4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 72
    iput-object p1, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->bitmapClass:Ljava/lang/Class;

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->creationTime:J

    return-void

    .line 67
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Renderer and tile must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TBitmapType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 92
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v1, "commandrenderrmsdk execute"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 99
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->creationTime:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3a98

    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    .line 105
    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "skip tile rendering due to maturity: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 109
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->bitmapClass:Ljava/lang/Class;

    const-class v2, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Couldn\'t render page "

    if-eqz v0, :cond_9

    .line 110
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 111
    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v3, "commandrenderrmsdk Bitmap"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->getNextBuffer()[I

    move-result-object v0

    if-nez v0, :cond_4

    .line 119
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v0

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    mul-int v0, v0, v3

    new-array v0, v0, [I

    goto :goto_0

    .line 120
    :cond_4
    array-length v3, v0

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v4

    iget-object v5, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v5}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v5

    mul-int v4, v4, v5

    if-ge v3, v4, :cond_5

    .line 121
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v0

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    mul-int v0, v0, v3

    new-array v0, v0, [I

    .line 123
    :cond_5
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getZoom()I

    move-result v5

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v6

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v7

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v8

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 124
    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v9

    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->isGrayScale()Z

    move-result v10

    move-object v4, v0

    .line 123
    invoke-interface/range {v3 .. v10}, Lde/telekom/epub/dom/interfaces/Renderer;->renderTarget([IIIIIIZ)[I

    if-eqz v0, :cond_8

    .line 130
    :try_start_0
    sget-object v2, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v3, "dithertest"

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_6

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v2

    goto :goto_1

    :cond_6
    const/4 v2, 0x1

    :goto_1
    iget-object v4, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 132
    invoke-virtual {v4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v4

    if-lez v4, :cond_7

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    :cond_7
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 131
    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 135
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_2
    return-object v1

    .line 127
    :cond_8
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    new-instance v1, Lde/telekom/epub/dom/RenderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lde/telekom/epub/dom/RenderException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 138
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->bitmapClass:Ljava/lang/Class;

    const-class v3, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 139
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 140
    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v1, "commandrenderrmsdk BitmapIntegerArray"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    :cond_a
    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getZoom()I

    move-result v4

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v5

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v6

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v7

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 143
    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v8

    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->isGrayScale()Z

    move-result v9

    .line 142
    invoke-interface/range {v3 .. v9}, Lde/telekom/epub/dom/interfaces/Renderer;->render(IIIIIZ)[I

    move-result-object v0

    if-eqz v0, :cond_b

    .line 147
    new-instance v1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;-><init>([III)V

    return-object v1

    .line 145
    :cond_b
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    new-instance v1, Lde/telekom/epub/dom/RenderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lde/telekom/epub/dom/RenderException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 150
    :cond_c
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 151
    sget-object v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    const-string v2, "commandrenderrmsdk else"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_d
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v2

    mul-int v0, v0, v2

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 158
    sget-object v2, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OutOfMemory while allocating Tile buffer. Will Retry, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 161
    :try_start_2
    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    mul-int v2, v2, v3

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_2

    .line 170
    :goto_3
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 171
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 172
    iget-object v1, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getZoom()I

    move-result v3

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v4

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v5

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v6

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 173
    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v7

    iget-object v2, p0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v2}, Lde/telekom/epub/dom/Tile;->isGrayScale()Z

    move-result v8

    move-object v2, v0

    .line 172
    invoke-interface/range {v1 .. v8}, Lde/telekom/epub/dom/interfaces/Renderer;->renderDirectly(Ljava/nio/ByteBuffer;IIIIIZ)V

    return-object v0

    .line 163
    :catch_2
    sget-object v2, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OutOfMemory while allocating Tile buffer, SECOND TIME. Will give up now, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-static {}, Ljava/lang/System;->gc()V

    return-object v1
.end method
