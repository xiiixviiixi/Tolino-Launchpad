.class final Lde/telekom/epub/ui/activities/NativeReaderPreloader;
.super Ljava/lang/Object;
.source "NativeReaderPreloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;
    }
.end annotation


# static fields
.field private static final ENGINE_LOCK:Ljava/lang/Object;

.field private static final LOCK:Ljava/lang/Object;

.field private static final PREFS:Ljava/lang/String; = "native_reader_progress"

.field private static final STATE_ERROR:I = 0x3

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_OPENING:I = 0x1

.field private static final STATE_READY:I = 0x2

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"

.field static final bg:Ljava/util/concurrent/ExecutorService;

.field private static busy:Z

.field private static engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

.field private static key:Ljava/lang/String;

.field private static lastError:Ljava/lang/String;

.field private static pages:I

.field private static preGamma:I

.field private static prePage0:I

.field private static preRgba:[B

.field private static state:I

.field private static warmScheduled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ENGINE_LOCK:Ljava/lang/Object;

    .line 31
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->bg:Ljava/util/concurrent/ExecutorService;

    .line 36
    const/4 v0, 0x0

    sput v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 38
    const/4 v0, -0x1

    sput v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    .line 39
    const/16 v0, 0xf

    sput v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preGamma:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    .registers 3

    .line 20
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ensureEngine(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 20
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1002(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 20
    sput-object p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->lastError:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;)I
    .registers 1

    .line 20
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->readGamma(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .registers 1

    .line 20
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(I)I
    .registers 1

    .line 20
    sput p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    return p0
.end method

.method static synthetic access$602(I)I
    .registers 1

    .line 20
    sput p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    return p0
.end method

.method static synthetic access$702(I)I
    .registers 1

    .line 20
    sput p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preGamma:I

    return p0
.end method

.method static synthetic access$802([B)[B
    .registers 1

    .line 20
    sput-object p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    return-object p0
.end method

.method static synthetic access$902(I)I
    .registers 1

    .line 20
    sput p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    return p0
.end method

.method static acquire(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;
    .registers 31

    .line 258
    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 259
    invoke-static/range {p1 .. p2}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->makeKey(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Ljava/lang/String;

    move-result-object v3

    .line 260
    sget-object v4, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 261
    :try_start_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x7530

    add-long/2addr v5, v7

    .line 262
    :goto_14
    sget v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    const/4 v7, 0x1

    if-ne v0, v7, :cond_2f

    .line 263
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_157

    sub-long v8, v5, v8

    .line 264
    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-gtz v0, :cond_26

    goto :goto_2f

    .line 266
    :cond_26
    :try_start_26
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_2b
    .catch Ljava/lang/InterruptedException; {:try_start_26 .. :try_end_2b} :catch_2c
    .catchall {:try_start_26 .. :try_end_2b} :catchall_157

    goto :goto_2d

    .line 267
    :catch_2c
    move-exception v0

    :goto_2d
    nop

    .line 268
    goto :goto_14

    .line 269
    :cond_2f
    :goto_2f
    :try_start_2f
    sget-boolean v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-nez v0, :cond_8d

    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    sget v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    if-ne v0, v5, :cond_8d

    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-eqz v0, :cond_8d

    .line 270
    sput-boolean v7, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    .line 271
    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;-><init>()V

    .line 272
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    iput-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    .line 273
    sget v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    iput v1, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->pages:I

    .line 274
    sget v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    iput v1, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->prePage0:I

    .line 275
    sget v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preGamma:I

    iput v1, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->gamma:I

    .line 278
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    iput-object v1, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preRgba:[B

    .line 279
    sput-object v6, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    .line 280
    iput-boolean v7, v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preloaded:Z

    .line 281
    const-string v1, "TOLINO_NATIVE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acquire reused preload pages="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    add-int/2addr v3, v7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    monitor-exit v4

    return-object v0

    .line 284
    :cond_8d
    sput-boolean v7, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    .line 285
    sput v7, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 286
    sput-object v3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    .line 287
    const/4 v0, 0x0

    sput v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    .line 288
    const/4 v7, -0x1

    sput v7, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    .line 289
    sput-object v6, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    .line 290
    sput-object v6, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->lastError:Ljava/lang/String;

    .line 291
    monitor-exit v4
    :try_end_9e
    .catchall {:try_start_2f .. :try_end_9e} :catchall_157

    .line 293
    :try_start_9e
    iget v4, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget v8, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    invoke-static {v2, v4, v8}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ensureEngine(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v4

    .line 294
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->readGamma(Landroid/content/Context;)I

    move-result v2

    .line 295
    invoke-virtual {v4, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->setGamma(I)Z

    .line 296
    iget v11, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    iget v12, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    iget-object v13, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    iget v14, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    iget v15, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    iget v8, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    iget v10, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    iget v9, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    iget v0, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    iget-object v6, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    iget-boolean v7, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    iget-object v5, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    move/from16 v26, v2

    iget v2, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I
    :try_end_c9
    .catchall {:try_start_9e .. :try_end_c9} :catchall_12e

    move-object/from16 v27, v3

    :try_start_cb
    iget v3, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    move/from16 v18, v9

    move-object v9, v4

    move/from16 v17, v10

    move-object/from16 v10, p1

    move/from16 v16, v8

    move/from16 v19, v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v22, v5

    move/from16 v23, v2

    move/from16 v24, v3

    move/from16 v25, v1

    invoke-virtual/range {v9 .. v25}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v0

    .line 299
    if-lez v0, :cond_120

    .line 300
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_ef
    .catchall {:try_start_cb .. :try_end_ef} :catchall_12a

    .line 301
    :try_start_ef
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;
    :try_end_f1
    .catchall {:try_start_ef .. :try_end_f1} :catchall_11b

    move-object/from16 v3, v27

    :try_start_f3
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_101

    .line 302
    sput v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    .line 303
    const/4 v2, 0x2

    sput v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 304
    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 306
    :cond_101
    monitor-exit v1
    :try_end_102
    .catchall {:try_start_f3 .. :try_end_102} :catchall_119

    .line 307
    :try_start_102
    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;

    invoke-direct {v1}, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;-><init>()V

    .line 308
    iput-object v4, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    .line 309
    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->pages:I

    .line 310
    const/4 v0, -0x1

    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->prePage0:I

    .line 311
    move/from16 v0, v26

    iput v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->gamma:I

    .line 312
    const/4 v0, 0x0

    iput-object v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preRgba:[B

    .line 313
    const/4 v0, 0x0

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->preloaded:Z
    :try_end_118
    .catchall {:try_start_102 .. :try_end_118} :catchall_12e

    .line 314
    return-object v1

    .line 306
    :catchall_119
    move-exception v0

    goto :goto_11e

    :catchall_11b
    move-exception v0

    move-object/from16 v3, v27

    :goto_11e
    :try_start_11e
    monitor-exit v1
    :try_end_11f
    .catchall {:try_start_11e .. :try_end_11f} :catchall_119

    :try_start_11f
    throw v0

    .line 299
    :cond_120
    move-object/from16 v3, v27

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "document has no pages"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12a
    .catchall {:try_start_11f .. :try_end_12a} :catchall_12e

    .line 315
    :catchall_12a
    move-exception v0

    move-object/from16 v3, v27

    goto :goto_12f

    :catchall_12e
    move-exception v0

    .line 316
    :goto_12f
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 317
    :try_start_132
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_146

    .line 318
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->lastError:Ljava/lang/String;

    .line 319
    const/4 v2, 0x3

    sput v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 320
    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 322
    :cond_146
    monitor-exit v1
    :try_end_147
    .catchall {:try_start_132 .. :try_end_147} :catchall_154

    .line 323
    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-eqz v1, :cond_14e

    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    .line 324
    :cond_14e
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 322
    :catchall_154
    move-exception v0

    :try_start_155
    monitor-exit v1
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_154

    throw v0

    .line 291
    :catchall_157
    move-exception v0

    :try_start_158
    monitor-exit v4
    :try_end_159
    .catchall {:try_start_158 .. :try_end_159} :catchall_157

    goto :goto_15b

    :goto_15a
    throw v0

    :goto_15b
    goto :goto_15a
.end method

.method private static ensureEngine(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    .registers 8

    .line 76
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ENGINE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 77
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-nez v1, :cond_32

    .line 78
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 79
    new-instance v3, Lde/telekom/epub/ui/activities/NativeEpubEngine;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-virtual {v3, p1, p2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->init(II)V

    .line 81
    sput-object v3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    .line 82
    const-string p0, "TOLINO_NATIVE"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "engine ready initMs="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_32
    sget-object p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    monitor-exit v0

    return-object p0

    .line 85
    :catchall_36
    move-exception p0

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_36

    throw p0
.end method

.method private static makeKey(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Ljava/lang/String;
    .registers 6

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 67
    iget-object v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_2d

    move-object v1, v2

    goto :goto_2f

    :cond_2d
    iget-object v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    :goto_2f
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v3, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v3, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 70
    iget-object v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    if-nez v1, :cond_7b

    move-object v1, v2

    goto :goto_7d

    :cond_7b
    iget-object v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    :goto_7d
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 71
    iget-object v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    if-nez v1, :cond_96

    goto :goto_98

    :cond_96
    iget-object v2, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->hyphLang:Ljava/lang/String;

    :goto_98
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->indentPct:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->paraPct:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->embeddedStyle:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 66
    return-object p0
.end method

.method static noteOpenedPage(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;II[B)V
    .registers 5

    .line 330
    if-eqz p0, :cond_1d

    if-nez p1, :cond_5

    goto :goto_1d

    .line 331
    :cond_5
    sget-object p4, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter p4

    .line 332
    :try_start_8
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->makeKey(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    .line 333
    sput p2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    .line 334
    sput p3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    .line 338
    const/4 p0, 0x0

    sput-object p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    .line 339
    const/4 p0, 0x2

    sput p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 340
    monitor-exit p4

    .line 341
    return-void

    .line 340
    :catchall_1a
    move-exception p0

    monitor-exit p4
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1a

    throw p0

    .line 330
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static preload(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    .registers 8

    .line 184
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->makeKey(Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)Ljava/lang/String;

    move-result-object v0

    .line 185
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 186
    :try_start_7
    sget-boolean v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    if-eqz v2, :cond_d

    monitor-exit v1

    return-void

    .line 187
    :cond_d
    sget v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_14

    monitor-exit v1

    return-void

    .line 188
    :cond_14
    sget-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    sget v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_23

    monitor-exit v1

    return-void

    .line 189
    :cond_23
    sput v3, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    .line 190
    sput-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->key:Ljava/lang/String;

    .line 191
    const/4 v2, 0x0

    sput v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->pages:I

    .line 192
    const/4 v2, -0x1

    sput v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->prePage0:I

    .line 193
    const/16 v2, 0xf

    sput v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preGamma:I

    .line 194
    const/4 v2, 0x0

    sput-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preRgba:[B

    .line 195
    sput-object v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->lastError:Ljava/lang/String;

    .line 196
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_7 .. :try_end_37} :catchall_42

    .line 197
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;

    invoke-direct {v2, p0, p2, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader$2;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 251
    return-void

    .line 196
    :catchall_42
    move-exception p0

    :try_start_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw p0
.end method

.method static preloadForDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .registers 5

    .line 144
    if-eqz p0, :cond_60

    if-nez p1, :cond_5

    goto :goto_60

    .line 145
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".epub"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_56

    .line 147
    :cond_1c
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v1
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_57

    if-nez v1, :cond_2e

    goto :goto_55

    .line 149
    :cond_2e
    nop

    .line 151
    const/4 v1, 0x0

    :try_start_30
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3d

    .line 152
    invoke-static {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDeliverableSettings(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_3c

    move-object v1, p1

    goto :goto_3d

    .line 154
    :catchall_3c
    move-exception p1

    :cond_3d
    :goto_3d
    nop

    .line 155
    if-nez v1, :cond_46

    .line 156
    :try_start_40
    invoke-static {}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v1
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_45

    goto :goto_46

    :catchall_45
    move-exception p1

    .line 158
    :cond_46
    :goto_46
    if-nez v1, :cond_49

    return-void

    .line 159
    :cond_49
    :try_start_49
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 160
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->computeStyle(Landroid/content/Context;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object p1

    .line 161
    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preload(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    :try_end_54
    .catchall {:try_start_49 .. :try_end_54} :catchall_57

    .line 164
    goto :goto_5f

    .line 148
    :cond_55
    :goto_55
    return-void

    .line 146
    :cond_56
    :goto_56
    return-void

    .line 162
    :catchall_57
    move-exception p0

    .line 163
    const-string p1, "TOLINO_NATIVE"

    const-string v0, "preloadForDeliverable failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 165
    :goto_5f
    return-void

    .line 144
    :cond_60
    :goto_60
    return-void
.end method

.method static preloadForPath(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 169
    if-nez p0, :cond_3

    return-void

    .line 170
    :cond_3
    :try_start_3
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->normalizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 171
    if-eqz p1, :cond_39

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".epub"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_39

    .line 172
    :cond_16
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_28

    goto :goto_38

    .line 174
    :cond_28
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 175
    invoke-static {}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    .line 176
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->computeStyle(Landroid/content/Context;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    move-result-object v0

    .line 177
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preload(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_3a

    .line 180
    goto :goto_42

    .line 173
    :cond_38
    :goto_38
    return-void

    .line 171
    :cond_39
    :goto_39
    return-void

    .line 178
    :catchall_3a
    move-exception p0

    .line 179
    const-string p1, "TOLINO_NATIVE"

    const-string v0, "preloadForPath failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 181
    :goto_42
    return-void
.end method

.method static preloadLast(Landroid/content/Context;)V
    .registers 7

    .line 112
    if-nez p0, :cond_3

    return-void

    .line 113
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 114
    const-string v0, "native_reader_progress"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 115
    const-string v2, "last_path"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 116
    if-eqz v2, :cond_9d

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_9d

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_29

    goto :goto_9d

    .line 120
    :cond_29
    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

    invoke-direct {v3}, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;-><init>()V

    .line 121
    const-string v4, "last_w"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    .line 122
    const-string v4, "last_h"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    .line 123
    const-string v1, "last_face"

    const-string v4, "Droid Serif"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->face:Ljava/lang/String;

    .line 124
    const-string v1, "last_size"

    const/16 v4, 0x1f

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->sizePx:I

    .line 125
    const-string v1, "last_line"

    const/16 v4, 0x64

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->linePercent:I

    .line 126
    const-string v1, "last_left"

    const/16 v4, 0x18

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->left:I

    .line 127
    const-string v1, "last_top"

    const/16 v5, 0xc

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->top:I

    .line 128
    const-string v1, "last_right"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->right:I

    .line 129
    const-string v1, "last_bottom"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->bottom:I

    .line 130
    const-string v1, "last_align"

    const-string v4, "none"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->align:Ljava/lang/String;

    .line 131
    iget v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->w:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_99

    iget v0, v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;->h:I

    if-ge v0, v1, :cond_95

    goto :goto_99

    .line 135
    :cond_95
    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->preload(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;)V

    .line 138
    goto :goto_a9

    .line 132
    :cond_99
    :goto_99
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->scheduleWarm(Landroid/content/Context;)V

    .line 133
    return-void

    .line 117
    :cond_9d
    :goto_9d
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->scheduleWarm(Landroid/content/Context;)V
    :try_end_a0
    .catchall {:try_start_3 .. :try_end_a0} :catchall_a1

    .line 118
    return-void

    .line 136
    :catchall_a1
    move-exception p0

    .line 137
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "preloadLast failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    :goto_a9
    return-void
.end method

.method private static readGamma(Landroid/content/Context;)I
    .registers 4

    .line 56
    nop

    .line 58
    const/4 v0, 0x0

    const/16 v1, 0xf

    :try_start_4
    const-string v2, "native_reader_prefs"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "contrast_index"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    goto :goto_12

    .line 59
    :catchall_11
    move-exception p0

    :goto_12
    nop

    .line 60
    if-gez v1, :cond_16

    goto :goto_17

    :cond_16
    move v0, v1

    .line 61
    :goto_17
    const/16 p0, 0x38

    if-le v0, p0, :cond_1d

    const/16 v0, 0x38

    .line 62
    :cond_1d
    return v0
.end method

.method static release()V
    .registers 2

    .line 344
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 345
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    .line 346
    monitor-exit v0

    .line 347
    return-void

    .line 346
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static scheduleWarm(Landroid/content/Context;)V
    .registers 3

    .line 89
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 90
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

    if-nez v1, :cond_23

    sget-boolean v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->busy:Z

    if-nez v1, :cond_23

    sget v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->state:I

    if-nez v1, :cond_23

    sget-boolean v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z

    if-eqz v1, :cond_14

    goto :goto_23

    .line 91
    :cond_14
    const/4 v1, 0x1

    sput-boolean v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z

    .line 92
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_25

    .line 93
    sget-object v0, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/activities/NativeReaderPreloader$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader$1;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 107
    return-void

    .line 90
    :cond_23
    :goto_23
    :try_start_23
    monitor-exit v0

    return-void

    .line 92
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_25

    throw p0
.end method
